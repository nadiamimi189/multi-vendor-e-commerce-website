<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('admin');

$vendors = all("SELECT v.id, v.store_name, v.status, v.icon, v.color, v.logo
                FROM vendors v
                ORDER BY v.store_name");

$rows = [];
$totals = ['available' => 0, 'earned' => 0, 'paid' => 0, 'requested' => 0, 'awaiting_payment' => 0,
    'cod_earned' => 0, 'cod_awaiting' => 0, 'online_earned' => 0, 'online_awaiting' => 0];
foreach ($vendors as $vendor) {
    $balance = vendor_balance((int)$vendor['id']);
    $rows[] = ['vendor' => $vendor, 'balance' => $balance];
    foreach ($totals as $key => $_) {
        $totals[$key] += (float)$balance[$key];
    }
}

panel_header('admin', 'Vendor balances', 'balance');
?>
<div class="row g-3 mb-3">
  <?= stat_card('Available balances', money($totals['available']), 'bi-wallet2', 'blue') ?>
  <?= stat_card('Earned', money($totals['earned']), 'bi-cash-stack', 'purple') ?>
  <?= stat_card('Paid out', money($totals['paid']), 'bi-check2-circle', 'green') ?>
  <?= stat_card('Requested', money($totals['requested']), 'bi-hourglass-split', 'orange') ?>
</div>

<div class="row g-3 mb-3">
  <div class="col-md-6">
    <div class="card-box h-100">
      <h5><i class="bi bi-cash-coin text-success me-2"></i>Cash on delivery payments</h5>
      <div class="pnl-row"><span>Confirmed COD earnings</span><b><?= e(money($totals['cod_earned'])) ?></b></div>
      <div class="pnl-row"><span>Waiting for COD confirmation</span><b><?= e(money($totals['cod_awaiting'])) ?></b></div>
    </div>
  </div>
  <div class="col-md-6">
    <div class="card-box h-100">
      <h5><i class="bi bi-credit-card text-primary me-2"></i>Online payments</h5>
      <div class="pnl-row"><span>Confirmed online earnings</span><b><?= e(money($totals['online_earned'])) ?></b></div>
      <div class="pnl-row"><span>Waiting for online confirmation</span><b><?= e(money($totals['online_awaiting'])) ?></b></div>
    </div>
  </div>
</div>

<div class="card-box p-0">
  <div class="table-responsive">
    <table class="table tbl align-middle mb-0">
      <thead>
        <tr>
          <th>Vendor</th>
          <th class="text-end">Earned</th>
          <th class="text-end">COD confirmed</th>
          <th class="text-end">Online confirmed</th>
          <th class="text-end">Paid out</th>
          <th class="text-end">Requested</th>
          <th class="text-end">Awaiting payment</th>
          <th class="text-end">Available balance</th>
          <th></th>
        </tr>
      </thead>
      <tbody>
      <?php foreach ($rows as $row): ?>
        <?php $vendor = $row['vendor']; $balance = $row['balance']; ?>
        <tr>
          <td>
            <div class="d-flex align-items-center gap-2">
              <?= vendor_avatar($vendor) ?>
              <div>
                <b><?= e($vendor['store_name']) ?></b>
                <div class="small"><?= badge($vendor['status']) ?></div>
              </div>
            </div>
          </td>
          <td class="text-end"><?= e(money($balance['earned'])) ?></td>
          <td class="text-end"><?= e(money($balance['cod_earned'])) ?></td>
          <td class="text-end"><?= e(money($balance['online_earned'])) ?></td>
          <td class="text-end"><?= e(money($balance['paid'])) ?></td>
          <td class="text-end"><?= e(money($balance['requested'])) ?></td>
          <td class="text-end"><?= e(money($balance['awaiting_payment'])) ?></td>
          <td class="text-end fw-bold <?= money_tone($balance['available']) ?>"><?= e(money($balance['available'])) ?></td>
          <td class="text-end">
            <a class="btn btn-sm btn-outline-primary" href="<?= url('admin/vendor.php?id=' . (int)$vendor['id']) ?>">
              <i class="bi bi-eye"></i> View vendor
            </a>
          </td>
        </tr>
      <?php endforeach; ?>
      <?php if (!$rows): ?>
        <tr><td colspan="9" class="empty"><i class="bi bi-wallet2"></i>No vendors found</td></tr>
      <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?php panel_footer();
