<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('vendor');
$v = current_vendor();
$vid = (int)$v['id'];

[$from, $to] = date_range();
$status = input('status');
$payment = input('payment');
$query = input('q');

$where = ['oi.vendor_id = ?', 'DATE(COALESCE(oi.delivered_at, oi.created_at)) BETWEEN ? AND ?'];
$params = [$vid, $from, $to];
if (in_array($status, item_statuses(), true)) {
    $where[] = 'oi.status = ?';
    $params[] = $status;
}
if (in_array($payment, ['paid', 'unpaid'], true)) {
    $where[] = 'o.payment_status = ?';
    $params[] = $payment;
}
if ($query !== '') {
    $where[] = '(o.order_no LIKE ? OR o.name LIKE ? OR oi.name LIKE ?)';
    $params[] = "%$query%";
    $params[] = "%$query%";
    $params[] = "%$query%";
}
$whereSql = implode(' AND ', $where);

$baseSelect = "FROM order_items oi
    JOIN orders o ON o.id = oi.order_id
    WHERE $whereSql";
$summary = one("SELECT COUNT(*) units,
    COALESCE(SUM(oi.qty),0) quantities,
    COALESCE(SUM(oi.price*oi.qty),0) gross,
    COALESCE(SUM(oi.commission_amount),0) commission,
    COALESCE(SUM(oi.vendor_earning),0) earning
    $baseSelect", $params);

$per = 20;
$total = (int)val("SELECT COUNT(*) $baseSelect", $params);
$rows = all("SELECT oi.*, o.order_no, o.name AS customer_name, o.payment_status, o.payment_method,
    o.created_at AS order_date
    $baseSelect
    ORDER BY COALESCE(oi.delivered_at, oi.created_at) DESC, oi.id DESC
    LIMIT $per OFFSET " . ((page_no() - 1) * $per), $params);

if (input('export') === 'csv') {
    $exportRows = all("SELECT oi.*, o.order_no, o.name AS customer_name, o.payment_status
        $baseSelect
        ORDER BY COALESCE(oi.delivered_at, oi.created_at) DESC, oi.id DESC", $params);
    csv_download('vendor-sales-' . $from . '_to_' . $to . '.csv',
        ['Order', 'Date', 'Product', 'Customer', 'Qty', 'Sale amount', 'Commission', 'Vendor earning', 'Item status', 'Payment'],
        array_map(fn($row) => [
            $row['order_no'],
            d($row['created_at']),
            $row['name'],
            $row['customer_name'],
            $row['qty'],
            $row['price'] * $row['qty'],
            $row['commission_amount'],
            $row['vendor_earning'],
            $row['status'],
            $row['payment_status'],
        ], $exportRows));
}

panel_header('vendor', 'Sales history', 'sales-history');
?>
<form class="toolbar no-print" method="get">
  <input type="text" class="form-control" name="q" value="<?= e($query) ?>" placeholder="Order, customer or product">
  <input type="date" class="form-control" name="from" value="<?= e($from) ?>">
  <input type="date" class="form-control" name="to" value="<?= e($to) ?>">
  <select class="form-select" name="status">
    <option value="">All statuses</option>
    <?php foreach (item_statuses() as $itemStatus): ?>
      <option value="<?= e($itemStatus) ?>" <?= $status === $itemStatus ? 'selected' : '' ?>><?= e(ucfirst($itemStatus)) ?></option>
    <?php endforeach; ?>
  </select>
  <select class="form-select" name="payment">
    <option value="">All payments</option>
    <option value="paid" <?= $payment === 'paid' ? 'selected' : '' ?>>Paid</option>
    <option value="unpaid" <?= $payment === 'unpaid' ? 'selected' : '' ?>>Unpaid</option>
  </select>
  <button class="btn btn-primary">Filter</button>
  <a class="btn btn-outline-secondary ms-auto" href="<?= e(qs(['export' => 'csv'])) ?>"><i class="bi bi-download"></i> CSV</a>
</form>

<div class="row g-3 mb-3">
  <?= stat_card('Sales lines', num($summary['units']), 'bi-receipt', 'purple') ?>
  <?= stat_card('Units sold', num($summary['quantities']), 'bi-box-seam', 'blue') ?>
  <?= stat_card('Gross sales', money($summary['gross']), 'bi-bag-check', 'orange') ?>
  <?= stat_card('Commission', money($summary['commission']), 'bi-percent', 'red') ?>
  <?= stat_card('Vendor earnings', '<span class="text-success">' . money($summary['earning']) . '</span>', 'bi-cash-stack', 'green') ?>
</div>

<div class="card-box p-0">
  <div class="table-responsive">
    <table class="table tbl align-middle mb-0">
      <thead>
        <tr>
          <th>Order</th>
          <th>Date</th>
          <th>Product</th>
          <th>Customer</th>
          <th class="text-end">Qty</th>
          <th class="text-end">Sale</th>
          <th class="text-end">Commission</th>
          <th class="text-end">Earning</th>
          <th>Status</th>
          <th>Payment</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach ($rows as $row): ?>
          <tr>
            <td><a class="fw-semibold" href="<?= url('vendor/order.php?id=' . (int)$row['order_id']) ?>"><?= e($row['order_no']) ?></a></td>
            <td><?= d($row['created_at']) ?></td>
            <td><?= e($row['name']) ?></td>
            <td><?= e($row['customer_name']) ?></td>
            <td class="text-end"><?= (int)$row['qty'] ?></td>
            <td class="text-end fw-semibold"><?= e(money((float)$row['price'] * (int)$row['qty'])) ?></td>
            <td class="text-end"><?= e(money($row['commission_amount'])) ?></td>
            <td class="text-end fw-semibold text-success"><?= e(money($row['vendor_earning'])) ?></td>
            <td><?= badge($row['status']) ?></td>
            <td><?= badge($row['payment_status']) ?><div class="small text-muted"><?= e(pay_label($row['payment_method'])) ?></div></td>
          </tr>
        <?php endforeach; ?>
        <?php if (!$rows): ?>
          <tr><td colspan="10" class="empty"><i class="bi bi-clock-history"></i>No sales found for this period</td></tr>
        <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?= pager($total, $per) ?>
<?php panel_footer();
