<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('admin');

$edit = ($_GET['edit'] ?? '') !== ''
    ? one('SELECT * FROM categories WHERE id = ? AND parent_id IS NULL', [(int)$_GET['edit']])
    : null;

if (is_post()) {
    $act = $_POST['action'] ?? '';
    $id = (int)($_POST['id'] ?? 0);
    try {
        if ($act === 'save') {
            $name = trim($_POST['name'] ?? '');
            if ($name === '') throw new RuntimeException('Parent category name is required.');

            $cur = $id
                ? one('SELECT * FROM categories WHERE id = ? AND parent_id IS NULL', [$id])
                : null;
            $img = save_upload($_FILES['image'] ?? ['error' => UPLOAD_ERR_NO_FILE]);
            $data = [
                'name' => $name,
                'parent_id' => null,
                'icon' => icon_ok(trim($_POST['icon'] ?? ''), 'bi-tag'),
                'color' => hex_ok($_POST['color'] ?? ''),
                'sort_order' => (int)($_POST['sort_order'] ?? 0),
                'active' => !empty($_POST['active']) ? 1 : 0,
                'is_trending' => !empty($_POST['is_trending']) ? 1 : 0,
            ];

            if ($img) {
                $data['image'] = $img;
                if ($cur) delete_upload($cur['image']);
            }
            if (!empty($_POST['remove_image']) && $cur) {
                delete_upload($cur['image']);
                $data['image'] = null;
            }

            if ($cur) {
                update('categories', $data, 'id = ?', [$id]);
            } else {
                $data['slug'] = unique_slug('categories', $name);
                insert('categories', $data);
            }
            flash('success', 'Parent category saved.');
        } elseif ($act === 'delete') {
            $cur = one('SELECT * FROM categories WHERE id = ? AND parent_id IS NULL', [$id]);
            if (!$cur) throw new RuntimeException('Parent category not found.');
            if (val('SELECT COUNT(*) FROM products WHERE category_id = ?', [$id])) {
                throw new RuntimeException('This parent category has products. Move or remove the products first.');
            }
            if (val('SELECT COUNT(*) FROM categories WHERE parent_id = ?', [$id])) {
                throw new RuntimeException('This parent category has sub-categories. Delete or move them first.');
            }
            delete_upload($cur['image'] ?? null);
            q('DELETE FROM categories WHERE id = ? AND parent_id IS NULL', [$id]);
            flash('success', 'Parent category deleted.');
        }
    } catch (RuntimeException $ex) {
        flash('error', e($ex->getMessage()));
    }
    redirect('admin/parent-categories.php');
}

$rows = all("SELECT c.*, (SELECT COUNT(*) FROM categories s WHERE s.parent_id = c.id) sub_count,
    (SELECT COUNT(*) FROM products p WHERE p.category_id = c.id) product_count
    FROM categories c WHERE c.parent_id IS NULL ORDER BY c.sort_order, c.name");
$e = $edit ?: [
    'id' => 0,
    'name' => '',
    'icon' => 'bi-grid',
    'color' => '#2563eb',
    'sort_order' => 0,
    'active' => 1,
    'is_trending' => 0,
    'image' => null,
];

panel_header('admin', 'Parent Categories', 'parent-categories');
?>
<div class="d-flex justify-content-between align-items-center mb-3">
  <div class="text-muted small">Create top-level categories for the shop and navigation.</div>
  <a class="btn btn-outline-secondary" href="<?= url('admin/categories.php') ?>"><i class="bi bi-diagram-3"></i> Manage sub-categories</a>
</div>
<div class="row g-3">
  <div class="col-lg-4">
    <div class="card-box">
      <h5><?= $edit ? 'Edit parent category' : 'Add parent category' ?></h5>
      <form method="post" enctype="multipart/form-data">
        <?= csrf_field() ?>
        <input type="hidden" name="action" value="save">
        <input type="hidden" name="id" value="<?= (int)$e['id'] ?>">

        <label class="form-label" for="parent-category-name">Name</label>
        <input id="parent-category-name" class="form-control mb-3" name="name" value="<?= e($e['name']) ?>" required>

        <div class="row">
          <div class="col-8">
            <label class="form-label">Icon <a href="https://icons.getbootstrap.com/" target="_blank" class="small">(browse)</a></label>
            <div class="input-group mb-3">
              <span class="input-group-text"><i class="bi <?= e($e['icon']) ?>" id="parentIconPreview"></i></span>
              <input class="form-control" name="icon" value="<?= e($e['icon']) ?>" placeholder="bi-grid" oninput="document.getElementById('parentIconPreview').className='bi '+this.value">
            </div>
          </div>
          <div class="col-4">
            <label class="form-label">Colour</label>
            <input type="color" class="form-control form-control-color mb-3" name="color" value="<?= e($e['color']) ?>">
          </div>
        </div>

        <label class="form-label" for="parent-category-image">Image <span class="text-muted">(optional)</span></label>
        <input id="parent-category-image" type="file" class="form-control mb-3" name="image" accept="image/jpeg,image/png,image/webp,image/gif">
        <?php if ($e['image']): ?>
          <div class="d-flex align-items-center gap-2 mb-3">
            <img src="<?= e(upload_url($e['image'])) ?>" class="preview-img" alt="">
            <label class="form-check-label"><input class="form-check-input me-1" type="checkbox" name="remove_image" value="1">Remove image</label>
          </div>
        <?php endif; ?>

        <label class="form-label" for="parent-category-order">Sort order</label>
        <input id="parent-category-order" type="number" class="form-control mb-3" name="sort_order" value="<?= (int)$e['sort_order'] ?>">
        <div class="form-check mb-2">
          <input class="form-check-input" type="checkbox" name="active" id="parent-category-active" value="1" <?= $e['active'] ? 'checked' : '' ?>>
          <label class="form-check-label" for="parent-category-active">Visible on the shop</label>
        </div>
        <div class="form-check mb-3">
          <input class="form-check-input" type="checkbox" name="is_trending" id="parent-trending-category" value="1" <?= $e['is_trending'] ? 'checked' : '' ?>>
          <label class="form-check-label" for="parent-trending-category">Show in Trending Categories</label>
        </div>
        <button class="btn btn-primary"><?= $edit ? 'Update parent category' : 'Add parent category' ?></button>
        <?php if ($edit): ?><a class="btn btn-outline-secondary" href="<?= url('admin/parent-categories.php') ?>">Cancel</a><?php endif; ?>
      </form>
    </div>
  </div>

  <div class="col-lg-8">
    <div class="card-box p-0">
      <div class="table-responsive">
        <table class="table tbl align-middle mb-0">
          <thead><tr><th>Parent category</th><th>Sub-categories</th><th>Products</th><th>Status</th><th></th></tr></thead>
          <tbody>
          <?php foreach ($rows as $c): ?>
            <tr>
              <td>
                <?php if ($c['image']): ?>
                  <img src="<?= e(upload_url($c['image'])) ?>" alt="" style="width:36px;height:36px;object-fit:contain;border-radius:8px;margin-right:8px">
                <?php else: ?>
                  <i class="bi <?= e($c['icon']) ?> me-2" style="color:<?= e(hex_ok($c['color'])) ?>"></i>
                <?php endif; ?>
                <b><?= e($c['name']) ?></b><?= $c['is_trending'] ? ' <span class="badge text-bg-warning ms-1">Trending</span>' : '' ?>
              </td>
              <td><?= (int)$c['sub_count'] ?></td>
              <td><?= (int)$c['product_count'] ?></td>
              <td><?= badge($c['active'] ? 'active' : 'hidden') ?></td>
              <td class="text-end text-nowrap">
                <a class="btn btn-sm btn-outline-primary" href="?edit=<?= (int)$c['id'] ?>">Edit</a>
                <form method="post" class="d-inline" data-confirm="Delete this parent category?">
                  <?= csrf_field() ?>
                  <input type="hidden" name="action" value="delete">
                  <input type="hidden" name="id" value="<?= (int)$c['id'] ?>">
                  <button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button>
                </form>
              </td>
            </tr>
          <?php endforeach; ?>
          <?php if (!$rows): ?>
            <tr><td colspan="5" class="empty"><i class="bi bi-grid"></i>No parent categories found</td></tr>
          <?php endif; ?>
          </tbody>
        </table>
      </div>
    </div>
  </div>
</div>
<?php panel_footer();
