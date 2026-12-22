<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
$admin = require_role('admin');
if (is_post()) {
    $action = $_POST['action'] ?? '';
    $id = (int)($_POST['id'] ?? 0);
    if (!in_array($action, ['pay', 'reject'], true)) {
        flash('error', 'Choose a valid payout action.');
        redirect('admin/payouts.php');
    }

    $pdo = db();
    $pdo->beginTransaction();
    try {
        $vendorId = val('SELECT vendor_id FROM payouts WHERE id = ?', [$id]);
        if (!$vendorId) {
            $pdo->rollBack();
            flash('error', 'This payout request no longer exists.');
            redirect('admin/payouts.php');
        }
        if (!one('SELECT id FROM vendors WHERE id = ? FOR UPDATE', [(int)$vendorId])) {
            $pdo->rollBack();
            flash('error', 'The vendor account for this payout no longer exists.');
            redirect('admin/payouts.php');
        }
        $p = one("SELECT p.*, u.email, u.name FROM payouts p JOIN vendors v ON v.id = p.vendor_id JOIN users u ON u.id = v.user_id WHERE p.id = ? AND p.status = 'requested' FOR UPDATE", [$id]);
        if (!$p) {
            $pdo->rollBack();
            flash('error', 'This request was already processed.');
            redirect('admin/payouts.php');
        }
        $noteValue = $_POST['note'] ?? '';
        $note = is_string($noteValue) ? trim($noteValue) : '';
        if ($action === 'pay') {
            $refValue = $_POST['ref'] ?? '';
            $ref = is_string($refValue) ? trim($refValue) : '';
            $updated = update('payouts', ['status' => 'paid', 'transaction_ref' => $ref ?: null, 'admin_note' => $note ?: null, 'processed_at' => now()], 'id = ? AND status = ?', [$p['id'], 'requested']);
        } else {
            $updated = update('payouts', ['status' => 'rejected', 'admin_note' => $note ?: null, 'processed_at' => now()], 'id = ? AND status = ?', [$p['id'], 'requested']);
        }
        if ($updated !== 1) throw new RuntimeException('The payout status could not be updated.');
        $pdo->commit();
    } catch (Throwable $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        throw $e;
    }

    if ($action === 'pay') {
        send_mail($p['email'], 'Payout of ' . money($p['amount']) . ' sent', email_html('Payout sent', '<p>Hi ' . e($p['name']) . ', we sent <b>' . e(money($p['amount'])) . '</b> to your ' . e($p['method']) . ' account <b>' . e($p['account']) . '</b>.' . ($ref ? '<br>Transaction reference: <b>' . e($ref) . '</b>' : '') . '</p>'));
        flash('success', 'Marked as paid and the vendor was notified.');
    } else {
        send_mail($p['email'], 'Payout request declined', email_html('Payout request declined', '<p>Hi ' . e($p['name']) . ', your payout request of ' . e(money($p['amount'])) . ' was declined.' . ($note !== '' ? '<br>Reason: ' . e($note) : '') . '</p><p>The amount is back in your available balance.</p>'));
        flash('success', 'Request rejected — the amount returns to the vendor balance.');
    }
    redirect('admin/payouts.php');
}
$st = input('status', 'requested');
$w = in_array($st, ['requested', 'paid', 'rejected']) ? 'p.status = ?' : '1'; $a = $w === '1' ? [] : [$st];
$rows = all("SELECT p.*, v.store_name, v.phone AS vendor_phone, v.payout_method AS default_method, v.payout_account AS default_account,
    u.name AS owner_name, u.email AS owner_email
    FROM payouts p JOIN vendors v ON v.id = p.vendor_id JOIN users u ON u.id = v.user_id
    WHERE $w ORDER BY p.id DESC LIMIT 200", $a);
panel_header('admin', 'Vendor payouts', 'payouts');
?>
<ul class="nav nav-pills mb-3"><?php foreach (['requested' => 'Requested', 'paid' => 'Paid', 'rejected' => 'Rejected', 'all' => 'All'] as $k => $l): ?><li class="nav-item"><a class="nav-link <?= $st === $k ? 'active' : '' ?>" href="?status=<?= $k ?>"><?= $l ?></a></li><?php endforeach; ?></ul>
<div class="card-box p-0"><div class="table-responsive"><table class="table tbl align-middle mb-0"><thead><tr><th>Vendor</th><th>Amount</th><th>Send to</th><th>Requested</th><th>Status</th><th></th></tr></thead><tbody>
<?php foreach ($rows as $p): ?>
<tr>
  <td class="fw-semibold"><?= e($p['store_name']) ?></td>
  <td class="fw-bold"><?= e(money($p['amount'])) ?></td>
  <td><?= e(strtoupper($p['method'])) ?> <b><?= e($p['account']) ?></b><?php if ($p['vendor_note']): ?><div class="small text-muted"><?= e($p['vendor_note']) ?></div><?php endif; ?></td>
  <td><?= dt($p['requested_at'], 'd M Y, h:i A') ?></td>
  <td><?= badge($p['status']) ?><?php if ($p['transaction_ref']): ?><div class="small text-muted">Ref <?= e($p['transaction_ref']) ?></div><?php endif; ?></td>
  <td class="text-end text-nowrap">
    <button type="button" class="btn btn-sm btn-outline-primary" data-bs-toggle="modal" data-bs-target="#payoutAccount<?= (int)$p['id'] ?>"><i class="bi bi-eye"></i> View account</button>
    <?php if ($p['status'] === 'requested'): ?>
      <button type="button" class="btn btn-sm btn-success" data-bs-toggle="modal" data-bs-target="#payoutPay<?= (int)$p['id'] ?>"><i class="bi bi-check2-circle"></i> Mark paid</button>
      <form method="post" class="d-inline" data-confirm="Reject this payout request? The amount will return to the vendor's available balance."><?= csrf_field() ?><input type="hidden" name="id" value="<?= (int)$p['id'] ?>"><input type="hidden" name="action" value="reject"><input type="hidden" name="note" value=""><button type="submit" class="btn btn-sm btn-outline-danger">Reject</button></form>
    <?php endif; ?>
  </td>
</tr>
<?php endforeach; ?>
<?php if (!$rows): ?><tr><td colspan="6" class="empty"><i class="bi bi-cash-coin"></i>No payout requests</td></tr><?php endif; ?></tbody></table></div></div>
  <?php foreach ($rows as $p): ?>
  <div class="modal fade" id="payoutAccount<?= (int)$p['id'] ?>" tabindex="-1" aria-labelledby="payoutAccountLabel<?= (int)$p['id'] ?>" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <div class="modal-header"><h5 class="modal-title" id="payoutAccountLabel<?= (int)$p['id'] ?>">Vendor payout account</h5><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
        <div class="modal-body">
          <dl class="row mb-0">
            <dt class="col-4">Vendor</dt><dd class="col-8"><?= e($p['store_name']) ?></dd>
            <dt class="col-4">Owner</dt><dd class="col-8"><?= e($p['owner_name']) ?></dd>
            <dt class="col-4">Email</dt><dd class="col-8"><?= e($p['owner_email']) ?></dd>
            <dt class="col-4">Phone</dt><dd class="col-8"><?= e($p['vendor_phone'] ?: '—') ?></dd>
            <dt class="col-4">Method</dt><dd class="col-8"><b><?= e(strtoupper($p['method'])) ?></b></dd>
            <dt class="col-4">Account</dt><dd class="col-8"><b><?= e($p['account']) ?></b></dd>
            <dt class="col-4">Amount</dt><dd class="col-8"><b><?= e(money($p['amount'])) ?></b></dd>
            <?php if ($p['vendor_note']): ?><dt class="col-4">Vendor note</dt><dd class="col-8"><?= e($p['vendor_note']) ?></dd><?php endif; ?>
          </dl>
        </div>
        <div class="modal-footer">
          <?php if ($p['status'] === 'requested'): ?><button type="button" class="btn btn-success" data-bs-dismiss="modal" data-bs-toggle="modal" data-bs-target="#payoutPay<?= (int)$p['id'] ?>"><i class="bi bi-check2-circle"></i> Mark paid</button><?php endif; ?>
          <button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Close</button>
        </div>
      </div>
    </div>
  </div>
  <?php if ($p['status'] === 'requested'): ?>
  <div class="modal fade" id="payoutPay<?= (int)$p['id'] ?>" tabindex="-1" aria-labelledby="payoutPayLabel<?= (int)$p['id'] ?>" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <form method="post" class="modal-content" data-confirm="Confirm that <?= e(money($p['amount'])) ?> was sent to this vendor account?">
        <?= csrf_field() ?>
        <input type="hidden" name="id" value="<?= (int)$p['id'] ?>">
        <input type="hidden" name="action" value="pay">
        <div class="modal-header"><h5 class="modal-title" id="payoutPayLabel<?= (int)$p['id'] ?>">Confirm payout payment</h5><button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button></div>
        <div class="modal-body">
          <div class="alert alert-info py-2 mb-3"><b><?= e($p['store_name']) ?></b><br><?= e(strtoupper($p['method'])) ?> · <b><?= e($p['account']) ?></b><br>Amount: <b><?= e(money($p['amount'])) ?></b></div>
          <label class="form-label" for="payoutRef<?= (int)$p['id'] ?>">Transaction reference <span class="text-muted">(optional)</span></label>
          <input id="payoutRef<?= (int)$p['id'] ?>" name="ref" class="form-control mb-3" maxlength="80" placeholder="e.g. transaction or transfer ID">
          <label class="form-label" for="payoutNote<?= (int)$p['id'] ?>">Admin note <span class="text-muted">(optional)</span></label>
          <textarea id="payoutNote<?= (int)$p['id'] ?>" name="note" class="form-control" rows="2" maxlength="250" placeholder="Payment details for your records"></textarea>
        </div>
        <div class="modal-footer"><button type="button" class="btn btn-outline-secondary" data-bs-dismiss="modal">Cancel</button><button type="submit" class="btn btn-success"><i class="bi bi-check2-circle"></i> Confirm paid</button></div>
      </form>
    </div>
  </div>
  <?php endif; ?>
  <?php endforeach; ?>
<?php panel_footer();
