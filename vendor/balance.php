<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
$u = require_role('vendor');
$v = current_vendor();
$bal = vendor_balance((int)$v['id']);
$vid = (int)$v['id'];
$min = (float)setting('min_payout', 500);
$payoutRows = all('SELECT * FROM payouts WHERE vendor_id = ? ORDER BY requested_at DESC, id DESC LIMIT 10', [$vid]);
$deliveredOrders = (int)val("SELECT COUNT(DISTINCT oi.order_id)
    FROM order_items oi
    JOIN orders o ON o.id = oi.order_id
    WHERE oi.vendor_id = ? AND oi.status = 'delivered' AND o.payment_status = 'paid'", [$vid]);
$unpaidOrders = (int)val("SELECT COUNT(DISTINCT oi.order_id)
    FROM order_items oi
    JOIN orders o ON o.id = oi.order_id
    WHERE oi.vendor_id = ? AND oi.status = 'delivered' AND o.payment_status = 'unpaid'", [$vid]);
$lastPayout = one("SELECT * FROM payouts WHERE vendor_id = ? AND status = 'paid' ORDER BY processed_at DESC, id DESC LIMIT 1", [$vid]);
$rejectedAmount = (float)val("SELECT COALESCE(SUM(amount),0) FROM payouts WHERE vendor_id = ? AND status = 'rejected'", [$vid]);
$canRequest = $bal['available'] >= $min;

panel_header('vendor', 'Account balance', 'balance');
?>
<div class="row g-3 mb-3">
  <?= stat_card('Available balance', '<span class="' . money_tone($bal['available']) . '">' . money($bal['available']) . '</span>', 'bi-wallet2', 'blue', $canRequest ? 'Ready for payout' : 'Minimum payout ' . money($min)) ?>
  <?= stat_card('Verified earnings', money($bal['earned']), 'bi-cash-stack', 'purple', num($deliveredOrders) . ' paid delivered orders') ?>
  <?= stat_card('Waiting for payment', money($bal['awaiting_payment']), 'bi-hourglass-split', 'orange', num($unpaidOrders) . ' unpaid delivered orders') ?>
  <?= stat_card('Paid out', money($bal['paid']), 'bi-check2-circle', 'green', $lastPayout ? 'Last payout ' . d($lastPayout['processed_at']) : 'No completed payout') ?>
</div>

<div class="row g-3 mb-3">
  <div class="col-md-6">
    <div class="card-box h-100">
      <h5><i class="bi bi-cash-coin text-success me-2"></i>Cash on delivery</h5>
      <div class="pnl-row"><span>Confirmed COD earnings</span><b class="text-success"><?= e(money($bal['cod_earned'])) ?></b></div>
      <div class="pnl-row"><span>Awaiting COD confirmation</span><b><?= e(money($bal['cod_awaiting'])) ?></b></div>
      <div class="small text-muted mt-2">Amount becomes available only after the admin confirms delivery and cash receipt.</div>
    </div>
  </div>
  <div class="col-md-6">
    <div class="card-box h-100">
      <h5><i class="bi bi-credit-card text-primary me-2"></i>Online payment</h5>
      <div class="pnl-row"><span>Confirmed online earnings</span><b class="text-success"><?= e(money($bal['online_earned'])) ?></b></div>
      <div class="pnl-row"><span>Awaiting online confirmation</span><b><?= e(money($bal['online_awaiting'])) ?></b></div>
      <div class="small text-muted mt-2">Includes bKash, Nagad, Rocket and bank payments confirmed by the admin.</div>
    </div>
  </div>
</div>

<div class="row g-3 mb-3">
  <div class="col-lg-5">
    <div class="card-box h-100">
      <h5>Balance summary</h5>
      <div class="pnl-row"><span>Verified delivered earnings</span><b><?= e(money2($bal['earned'])) ?></b></div>
      <div class="pnl-row"><span>Minus paid payouts</span><span>-<?= e(money2($bal['paid'])) ?></span></div>
      <div class="pnl-row"><span>Minus pending requests</span><span>-<?= e(money2($bal['requested'])) ?></span></div>
      <div class="pnl-row total"><span>Available balance</span><b class="<?= money_tone($bal['available']) ?>"><?= e(money2($bal['available'])) ?></b></div>
      <div class="small text-muted mt-3">
        Only delivered items from orders with confirmed payment count as earnings.
        Rejected payout requests return to the available balance.
      </div>
      <?php if ($rejectedAmount > 0): ?>
        <div class="small text-muted mt-2">Previously rejected requests: <?= e(money($rejectedAmount)) ?></div>
      <?php endif; ?>
      <a href="<?= url('vendor/payouts.php') ?>" class="btn <?= $canRequest ? 'btn-primary' : 'btn-outline-primary' ?> w-100 mt-3">
        <i class="bi bi-cash-coin me-1"></i><?= $canRequest ? 'Request a payout' : 'View payout options' ?>
      </a>
    </div>
  </div>

  <div class="col-lg-7">
    <div class="card-box h-100">
      <h5>Balance status</h5>
      <div class="pnl-row"><span>Available now</span><b class="<?= money_tone($bal['available']) ?>"><?= e(money($bal['available'])) ?></b></div>
      <div class="pnl-row"><span>Waiting for admin payment confirmation</span><b><?= e(money($bal['awaiting_payment'])) ?></b></div>
      <div class="pnl-row"><span>Payout requests under review</span><b><?= e(money($bal['requested'])) ?></b></div>
      <div class="pnl-row"><span>Minimum payout amount</span><b><?= e(money($min)) ?></b></div>
      <?php if ($bal['awaiting_payment'] > 0): ?>
        <div class="alert alert-info py-2 mt-3 mb-0"><i class="bi bi-info-circle me-1"></i>Awaiting-payment earnings are not withdrawable until the admin confirms customer payment.</div>
      <?php elseif (!$canRequest): ?>
        <div class="alert alert-secondary py-2 mt-3 mb-0"><i class="bi bi-wallet2 me-1"></i>Your balance must reach <?= e(money($min)) ?> before it can be withdrawn.</div>
      <?php endif; ?>
    </div>
  </div>
</div>

<div class="card-box p-0">
  <div class="p-3 pb-0"><h5>Recent payout activity</h5></div>
  <div class="table-responsive">
    <table class="table tbl align-middle mb-0">
      <thead><tr><th>Requested</th><th class="text-end">Amount</th><th>Method</th><th>Status</th><th>Processed</th></tr></thead>
      <tbody>
        <?php foreach ($payoutRows as $payout): ?>
          <tr>
            <td><?= dt($payout['requested_at'], 'd M Y') ?></td>
            <td class="text-end fw-semibold"><?= e(money($payout['amount'])) ?></td>
            <td><?= e(strtoupper($payout['method'])) ?> <span class="text-muted"><?= e($payout['account']) ?></span></td>
            <td><?= badge($payout['status']) ?></td>
            <td><?= $payout['processed_at'] ? dt($payout['processed_at'], 'd M Y') : '<span class="text-muted">—</span>' ?></td>
          </tr>
        <?php endforeach; ?>
        <?php if (!$payoutRows): ?>
          <tr><td colspan="5" class="empty"><i class="bi bi-cash-coin"></i>No payout activity yet</td></tr>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?php panel_footer();
