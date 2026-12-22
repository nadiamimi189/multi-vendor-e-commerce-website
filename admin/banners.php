<?php
require dirname(__DIR__) . '/includes/bootstrap.php';
require_role('admin');
$edit = ($_GET['edit'] ?? '') !== '' ? one('SELECT * FROM banners WHERE id = ?', [(int)$_GET['edit']]) : null;
if (is_post()) {
    $act = $_POST['action'] ?? ''; $id = (int)($_POST['id'] ?? 0);
    try {
        if ($act === 'save') {
            $cur = $id ? one('SELECT * FROM banners WHERE id = ?', [$id]) : null; $img = save_upload($_FILES['image'] ?? ['error' => UPLOAD_ERR_NO_FILE], 6);
            $data = ['position' => ($_POST['position'] ?? '') === 'promo' ? 'promo' : 'hero', 'title' => '', 'highlight' => '', 'subtitle' => '', 'chips' => '',
                'button_text' => '', 'link' => '', 'art' => '', 'bg_from' => '#ffffff', 'bg_to' => '#ffffff',
                'dark_text' => 0, 'sort_order' => (int)($_POST['sort_order'] ?? 0), 'active' => !empty($_POST['active']) ? 1 : 0];
            if ($img) { $data['image'] = $img; if ($cur) delete_upload($cur['image']); }
            if (!empty($_POST['remove_image']) && $cur && !$img) { delete_upload($cur['image']); $data['image'] = null; }
            $cur ? update('banners', $data, 'id = ?', [$id]) : insert('banners', $data); flash('success', 'Banner saved.');
        } elseif ($act === 'delete') { $b = one('SELECT image FROM banners WHERE id = ?', [$id]); if ($b) delete_upload($b['image']); q('DELETE FROM banners WHERE id = ?', [$id]); flash('success', 'Banner deleted.'); }
        elseif ($act === 'toggle') { q('UPDATE banners SET active = 1 - active WHERE id = ?', [$id]); }
    } catch (RuntimeException $ex) { flash('error', e($ex->getMessage())); }
    redirect('admin/banners.php');
}
$rows = all('SELECT * FROM banners ORDER BY position, sort_order, id');
$e = $edit ?: ['id' => 0, 'position' => 'hero', 'sort_order' => 0, 'active' => 1, 'image' => null];
panel_header('admin', 'Banners & slider', 'banners');
?>
<div class="row g-3"><div class="col-lg-5"><div class="card-box"><h5><?= $edit ? 'Edit banner' : 'Add banner' ?></h5><form method="post" enctype="multipart/form-data"><?= csrf_field() ?><input type="hidden" name="action" value="save"><input type="hidden" name="id" value="<?= (int)$e['id'] ?>">
 <label class="form-label">Where</label><select class="form-select mb-3" name="position"><option value="hero" <?= $e['position'] === 'hero' ? 'selected' : '' ?>>Home slider (big)</option><option value="promo" <?= $e['position'] === 'promo' ? 'selected' : '' ?>>Promo banner (currently hidden on storefront)</option></select>
 <label class="form-label">Full-slide background image</label><input type="file" class="form-control mb-2" name="image" accept="image/*"><?php if ($e['image']): ?><img src="<?= e(upload_url($e['image'])) ?>" class="preview-img mb-2" alt=""><div class="form-check mb-3"><input class="form-check-input" type="checkbox" name="remove_image" id="ri" value="1"><label class="form-check-label" for="ri">Remove current image</label></div><?php endif; ?>
 <label class="form-label">Order</label><input type="number" class="form-control mb-3" name="sort_order" value="<?= (int)$e['sort_order'] ?>">
 <div class="form-check mb-3"><input class="form-check-input" type="checkbox" name="active" id="ba" value="1" <?= $e['active'] ? 'checked' : '' ?>><label class="form-check-label" for="ba">Active</label></div><button class="btn btn-primary">Save banner</button> <?php if ($edit): ?><a href="<?= url('admin/banners.php') ?>" class="btn btn-outline-secondary">Cancel</a><?php endif; ?></form></div></div>
<div class="col-lg-7"><?php foreach ($rows as $b): ?><div class="card-box mb-2 d-flex gap-3 align-items-center"><div style="width:120px;height:62px;border-radius:10px;overflow:hidden;flex:none;background:#fff"><?php if (!empty($b['image'])): ?><img src="<?= e(upload_url($b['image'])) ?>" alt="" style="display:block;width:100%;height:100%;object-fit:cover"><?php endif; ?></div><div class="flex-grow-1"><b><?= $b['position'] === 'hero' ? 'Home slider' : 'Promo banner' ?></b><div class="small text-muted">Order <?= (int)$b['sort_order'] ?></div></div><?= badge($b['active'] ? 'active' : 'hidden') ?>
  <div class="text-nowrap"><form method="post" class="d-inline"><?= csrf_field() ?><input type="hidden" name="action" value="toggle"><input type="hidden" name="id" value="<?= $b['id'] ?>"><button class="btn btn-sm btn-outline-secondary"><?= $b['active'] ? 'Hide' : 'Show' ?></button></form> <a class="btn btn-sm btn-outline-primary" href="?edit=<?= $b['id'] ?>">Edit</a> <form method="post" class="d-inline" data-confirm="Delete banner?"><?= csrf_field() ?><input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="<?= $b['id'] ?>"><button class="btn btn-sm btn-outline-danger"><i class="bi bi-trash"></i></button></form></div></div><?php endforeach; ?>
<?php if (!$rows): ?><div class="card-box empty">No banners yet</div><?php endif; ?></div></div>
<?php panel_footer();
