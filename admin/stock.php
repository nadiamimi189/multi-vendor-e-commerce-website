<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('admin');

$vendorId = (int)input('vendor');
$search = input('q');
$stockFilter = input('stock');

$where = ['1'];
$args = [];
if ($vendorId) {
    $where[] = 'p.vendor_id = ?';
    $args[] = $vendorId;
}
if ($search !== '') {
    $where[] = '(p.name LIKE ? OR p.sku LIKE ?)';
    $like = '%' . $search . '%';
    array_push($args, $like, $like);
}
if ($stockFilter === 'low') {
    $where[] = 'p.stock BETWEEN 1 AND 5';
} elseif ($stockFilter === 'out') {
    $where[] = 'p.stock = 0';
}

$whereSql = implode(' AND ', $where);
$perPage = 25;
$total = (int)val("SELECT COUNT(*) FROM products p WHERE $whereSql", $args);
$rows = all(
    "SELECT p.id, p.name, p.sku, p.stock, p.status, p.vendor_id, v.store_name
     FROM products p JOIN vendors v ON v.id = p.vendor_id
     WHERE $whereSql
     ORDER BY p.stock ASC, v.store_name ASC, p.name ASC
     LIMIT $perPage OFFSET " . ((page_no() - 1) * $perPage),
    $args
);
$vendors = all('SELECT id, store_name FROM vendors ORDER BY store_name');
$selectedVendor = $vendorId ? one('SELECT id, store_name FROM vendors WHERE id = ?', [$vendorId]) : null;
$title = $selectedVendor ? $selectedVendor['store_name'] . ' stock' : 'Vendor stock';

panel_header('admin', $title, 'stock');
?>
<div class="toolbar">
  <form class="d-flex gap-2 flex-wrap" method="get">
    <input class="form-control" type="search" name="q" value="<?= e($search) ?>" placeholder="Search product or SKU">
    <select class="form-select" name="vendor">
      <option value="">All vendors</option>
      <?php foreach ($vendors as $vendor): ?>
        <option value="<?= (int)$vendor['id'] ?>" <?= $vendorId === (int)$vendor['id'] ? 'selected' : '' ?>><?= e($vendor['store_name']) ?></option>
      <?php endforeach; ?>
    </select>
    <select class="form-select" name="stock">
      <option value="">All stock levels</option>
      <option value="low" <?= $stockFilter === 'low' ? 'selected' : '' ?>>Low stock (1–5)</option>
      <option value="out" <?= $stockFilter === 'out' ? 'selected' : '' ?>>Out of stock</option>
    </select>
    <button class="btn btn-primary">Filter</button>
  </form>
</div>
<div class="card-box p-0">
  <div class="table-responsive">
    <table class="table tbl align-middle mb-0">
      <thead><tr><th>Vendor</th><th>Product</th><th>SKU</th><th class="text-end">Quantity</th><th>Stock level</th><th>Listing</th></tr></thead>
      <tbody>
      <?php foreach ($rows as $product): ?>
        <?php
          $quantity = (int)$product['stock'];
          $level = $quantity === 0 ? 'Out of stock' : ($quantity <= 5 ? 'Low stock' : 'In stock');
          $tone = $quantity === 0 ? 'text-danger' : ($quantity <= 5 ? 'text-warning' : 'text-success');
        ?>
        <tr>
          <td><a href="<?= url('admin/vendor.php?id=' . (int)$product['vendor_id']) ?>"><?= e($product['store_name']) ?></a></td>
          <td><a class="fw-semibold" href="<?= url('admin/product.php?id=' . (int)$product['id']) ?>"><?= e($product['name']) ?></a></td>
          <td><?= e($product['sku'] ?: '—') ?></td>
          <td class="text-end fw-bold <?= $tone ?>"><?= $quantity ?></td>
          <td><span class="badge text-bg-<?= $quantity === 0 ? 'danger' : ($quantity <= 5 ? 'warning' : 'success') ?>"><?= $level ?></span></td>
          <td><?= badge($product['status']) ?></td>
        </tr>
      <?php endforeach; ?>
      <?php if (!$rows): ?>
        <tr><td colspan="6" class="empty"><i class="bi bi-box-seam"></i>No matching stock records</td></tr>
      <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?= pager($total, $perPage) ?>
<?php panel_footer();
