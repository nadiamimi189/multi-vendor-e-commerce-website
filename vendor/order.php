<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('vendor'); $v = current_vendor(); $vid = (int)$v['id'];
$o = one('SELECT o.* FROM orders o WHERE o.id = ? AND EXISTS (SELECT 1 FROM order_items x WHERE x.order_id = o.id AND x.vendor_id = ?)', [(int)($_GET['id'] ?? 0), $vid]);
if (!$o) redirect('vendor/orders.php');
$flow = ['pending' => ['confirmed', 'cancelled'], 'confirmed' => ['processing', 'shipped', 'cancelled'], 'processing' => ['shipped', 'cancelled'], 'shipped' => ['delivered'], 'delivered' => [], 'cancelled' => [], 'returned' => []];
if (is_post()) {
    $action = $_POST['action'] ?? 'status';
    $item = one('SELECT * FROM order_items WHERE id = ? AND vendor_id = ? AND order_id = ?', [(int)($_POST['item_id'] ?? 0), $vid, $o['id']]);
    if (!$item) flash('error', 'Item not found.');
    elseif ($action === 'delete') {
        $paidOrder = $o['payment_status'] === 'paid';
        if (!in_array($item['status'], ['cancelled', 'returned'], true) && !$paidOrder) {
            flash('error', 'Only cancelled, returned, or paid items can be deleted.');
        } else {
            q('DELETE FROM order_items WHERE id = ? AND vendor_id = ? AND order_id = ?', [$item['id'], $vid, $o['id']]);
            if (!val('SELECT 1 FROM order_items WHERE order_id = ?', [$o['id']])) {
                update('orders', ['status' => 'cancelled'], 'id = ?', [$o['id']]);
            } else {
                refresh_order_status((int)$o['id']);
            }
            flash('success', 'Order item deleted.');
        }
    } else {
        $new = $_POST['status'] ?? '';
        if (!in_array($new, $flow[$item['status']] ?? [])) flash('error', 'That status change is not allowed from "' . $item['status'] . '".');
        else { set_item_status((int)$item['id'], $new, 'vendor:' . $v['store_name'], trim($_POST['note'] ?? ''), ['courier' => trim($_POST['courier'] ?? ''), 'tracking_no' => trim($_POST['tracking_no'] ?? '')]); flash('success', 'Item marked ' . $new . '.'); }
    }
    redirect('vendor/order.php?id=' . $o['id']);
}
$items = all('SELECT oi.*, p.stock AS remaining_stock FROM order_items oi LEFT JOIN products p ON p.id = oi.product_id WHERE oi.order_id = ? AND oi.vendor_id = ?', [$o['id'], $vid]);
$sum = array_sum(array_map(fn($i) => $i['price'] * $i['qty'], $items)); $earn = array_sum(array_column($items, 'vendor_earning')); $com = array_sum(array_column($items, 'commission_amount'));
panel_header('vendor', 'Order ' . $o['order_no'], 'orders');
?>
<div class="row g-3"><div class="col-lg-8"><div class="card-box"><h5>Your items in this order</h5>
<?php foreach ($items as $i): $next = $flow[$i['status']] ?? []; $nextStatus = ''; if ($i['status'] === 'pending') $nextStatus = 'confirmed'; elseif ($i['status'] === 'confirmed') $nextStatus = 'processing'; elseif ($i['status'] === 'processing') $nextStatus = 'shipped'; elseif ($i['status'] === 'shipped') $nextStatus = 'delivered'; ?><div class="border rounded-3 p-3 mb-2">
  <div class="d-flex justify-content-between flex-wrap gap-2">
    <div><b><?= e($i['name']) ?></b> × <?= (int)$i['qty'] ?><div class="small text-muted"><?= e(money($i['price'])) ?> each · you earn <?= e(money($i['vendor_earning'])) ?> after <?= e(money($i['commission_amount'])) ?> commission</div><div class="small <?= (int)$i['remaining_stock'] <= 5 ? 'text-danger' : 'text-success' ?> fw-semibold"><i class="bi bi-box-seam me-1"></i>Remaining stock: <?= $i['remaining_stock'] !== null ? (int)$i['remaining_stock'] : 'N/A' ?></div></div>
    <div class="d-flex align-items-center gap-2"><?= badge($i['status']) ?><?php if (in_array($i['status'], ['cancelled', 'returned'], true) || $o['payment_status'] === 'paid'): ?><form method="post" class="d-inline" data-confirm="Permanently delete this order item? This also removes it from vendor finance records."><?= csrf_field() ?><input type="hidden" name="action" value="delete"><input type="hidden" name="item_id" value="<?= (int)$i['id'] ?>"><button type="submit" class="btn btn-sm btn-outline-danger" title="Delete order item"><i class="bi bi-trash"></i></button></form><?php endif; ?></div>
  </div>
  <?php if ($i['status'] !== 'delivered' && $i['status'] !== 'cancelled' && $i['status'] !== 'returned'): ?>
    <form method="post" class="mt-3"><?= csrf_field() ?><input type="hidden" name="item_id" value="<?= (int)$i['id'] ?>">
      <?php if (in_array($i['status'], ['processing', 'shipped'], true)): ?>
        <div class="row g-2 mb-2"><div class="col-md-6"><input class="form-control form-control-sm" name="courier" placeholder="Courier name" value="<?= e($i['courier']) ?>"></div><div class="col-md-6"><input class="form-control form-control-sm" name="tracking_no" placeholder="Tracking number" value="<?= e($i['tracking_no']) ?>"></div></div>
      <?php else: ?>
        <input type="hidden" name="courier" value="<?= e($i['courier']) ?>"><input type="hidden" name="tracking_no" value="<?= e($i['tracking_no']) ?>">
      <?php endif; ?>
      <div class="order-status-actions">
        <button type="submit" name="status" value="confirmed" class="btn btn-sm <?= $i['status'] === 'pending' ? 'btn-primary' : 'btn-outline-secondary' ?>" <?= $i['status'] !== 'pending' ? 'disabled' : '' ?>><i class="bi bi-check2-circle me-1"></i>Confirmed</button>
        <button type="submit" name="status" value="processing" class="btn btn-sm <?= $i['status'] === 'confirmed' ? 'btn-primary' : 'btn-outline-secondary' ?>" <?= $i['status'] !== 'confirmed' ? 'disabled' : '' ?>><i class="bi bi-box-seam me-1"></i>Processing</button>
        <button type="submit" name="status" value="shipped" class="btn btn-sm <?= $i['status'] === 'processing' ? 'btn-primary' : 'btn-outline-secondary' ?>" <?= $i['status'] !== 'processing' ? 'disabled' : '' ?>><i class="bi bi-truck me-1"></i>Shipped</button>
        <button type="submit" name="status" value="delivered" class="btn btn-sm <?= $i['status'] === 'shipped' ? 'btn-success' : 'btn-outline-secondary' ?>" <?= $i['status'] !== 'shipped' ? 'disabled' : '' ?>><i class="bi bi-check2-all me-1"></i>Delivered</button>
        <?php if (in_array('cancelled', $next, true)): ?><button type="submit" name="status" value="cancelled" class="btn btn-sm btn-outline-danger ms-auto" data-confirm="Cancel this item?"><i class="bi bi-x-circle me-1"></i>Cancel</button><?php endif; ?>
      </div>
    </form>
  <?php elseif ($i['tracking_no']): ?>
    <div class="small text-muted mt-2"><i class="bi bi-truck me-1"></i><?= e($i['courier']) ?> · <?= e($i['tracking_no']) ?></div>
  <?php endif; ?>
</div><?php endforeach; ?>
<div class="d-flex justify-content-end gap-4 mt-3"><div>Items total <b><?= e(money($sum)) ?></b></div><div>Commission <b>-<?= e(money($com)) ?></b></div><div>Your earning <b class="profit"><?= e(money($earn)) ?></b></div></div></div></div>
<div class="col-lg-4"><div class="card-box mb-3"><h5>Ship to</h5><div class="small"><b><?= e($o['name']) ?></b><br><?= e($o['phone']) ?><br><?= nl2br(e($o['address'])) ?><br><?= e($o['city']) ?><?php if ($o['notes']): ?><div class="mt-2 text-muted">Customer note: <?= e($o['notes']) ?></div><?php endif; ?></div></div>
 <div class="card-box"><h5>Payment</h5><div class="small"><?= e(pay_label($o['payment_method'])) ?> · <?= badge($o['payment_status']) ?><div class="text-muted mt-1">Vendor earnings become available only after delivery and admin confirmation that payment was received. Delivery alone does not mark an order paid.</div></div></div></div>
<?php panel_footer();
