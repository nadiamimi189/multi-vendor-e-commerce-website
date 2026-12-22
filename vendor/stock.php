<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('vendor');
$vendor = current_vendor();
$vendorId = (int)$vendor['id'];

$search = input('q');
$stockFilter = input('stock');
$where = ['vendor_id = ?'];
$args = [$vendorId];

if ($search !== '') {
    $where[] = '(name LIKE ? OR sku LIKE ?)';
    $like = '%' . $search . '%';
    array_push($args, $like, $like);
}
if ($stockFilter === 'low') {
    $where[] = 'stock BETWEEN 1 AND 5';
} elseif ($stockFilter === 'out') {
    $where[] = 'stock = 0';
}

$whereSql = implode(' AND ', $where);
$perPage = 25;
$total = (int)val("SELECT COUNT(*) FROM products WHERE $whereSql", $args);
$rows = all(
    "SELECT id, name, sku, stock, status FROM products
     WHERE $whereSql ORDER BY stock ASC, name ASC
     LIMIT $perPage OFFSET " . ((page_no() - 1) * $perPage),
    $args
);
$summary = one(
    "SELECT COUNT(*) products,
            COALESCE(SUM(stock), 0) units,
            SUM(stock = 0) out_of_stock,
            SUM(stock BETWEEN 1 AND 5) low_stock
     FROM products WHERE vendor_id = ?",
    [$vendorId]
);

panel_header('vendor', 'Stock', 'stock');
?>
<div class="row g-3 mb-3">
  <?= stat_card('Products', num($summary['products']), 'bi-box-seam', 'blue', 'all listings') ?>
  <?= stat_card('Units in stock', num($summary['units']), 'bi-boxes', 'green', 'across your products') ?>
  <?= stat_card('Low stock', num($summary['low_stock']), 'bi-exclamation-triangle', 'orange', '5 units or fewer') ?>
  <?= stat_card('Out of stock', num($summary['out_of_stock']), 'bi-box2', 'red', 'needs replenishment') ?>
</div>
<form class="toolbar" method="get">
  <input class="form-control" type="search" name="q" value="<?= e($search) ?>" placeholder="Search product or SKU">
  <select class="form-select" name="stock">
    <option value="">All stock levels</option>
    <option value="low" <?= $stockFilter === 'low' ? 'selected' : '' ?>>Low stock (1–5)</option>
    <option value="out" <?= $stockFilter === 'out' ? 'selected' : '' ?>>Out of stock</option>
  </select>
  <button class="btn btn-primary">Filter</button>
  <a class="btn btn-outline-secondary" href="<?= url('vendor/products.php') ?>">Manage products</a>
</form>
<div class="card-box p-0">
  <div class="table-responsive">
    <table class="table tbl align-middle mb-0">
      <thead><tr><th>Product</th><th>SKU</th><th class="text-end">Quantity</th><th>Stock level</th><th>Listing</th></tr></thead>
      <tbody>
      <?php foreach ($rows as $product): ?>
        <?php
          $quantity = (int)$product['stock'];
          $level = $quantity === 0 ? 'Out of stock' : ($quantity <= 5 ? 'Low stock' : 'In stock');
          $tone = $quantity === 0 ? 'text-danger' : ($quantity <= 5 ? 'text-warning' : 'text-success');
        ?>
        <tr>
          <td class="fw-semibold"><?= e($product['name']) ?></td>
          <td><?= e($product['sku'] ?: '—') ?></td>
          <td class="text-end fw-bold <?= $tone ?>"><?= $quantity ?></td>
          <td><span class="badge text-bg-<?= $quantity === 0 ? 'danger' : ($quantity <= 5 ? 'warning' : 'success') ?>"><?= $level ?></span></td>
          <td><?= badge($product['status']) ?></td>
        </tr>
      <?php endforeach; ?>
      <?php if (!$rows): ?>
        <tr><td colspan="5" class="empty"><i class="bi bi-box-seam"></i>No matching stock records</td></tr>
      <?php endif; ?>
      </tbody>
    </table>
  </div>
</div>
<?= pager($total, $perPage) ?>
<?php panel_footer();
