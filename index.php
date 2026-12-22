<?php
require __DIR__ . '/includes/bootstrap.php';

$heroes = all("SELECT * FROM banners WHERE position = 'hero' AND active = 1 ORDER BY sort_order, id");
$topCats = all('SELECT * FROM categories WHERE active = 1 AND parent_id IS NULL ORDER BY sort_order, name LIMIT 9');
$flashEnd = setting('flash_sale_ends_at');
$flashLive = $flashEnd && strtotime($flashEnd) > time();
$flash = $flashLive ? all(PRODUCT_SELECT . ' WHERE ' . VISIBLE . ' AND p.is_flash = 1 ORDER BY p.sold_count DESC LIMIT 6') : [];
$trending = all("SELECT c.* FROM categories c
                 WHERE c.active = 1 AND c.is_trending = 1
                 ORDER BY c.sort_order, c.name LIMIT 9");
$featured = all(PRODUCT_SELECT . ' WHERE ' . VISIBLE . ' AND p.is_featured = 1 ORDER BY p.updated_at DESC LIMIT 6');
$new = all(PRODUCT_SELECT . ' WHERE ' . VISIBLE . ' ORDER BY p.created_at DESC, p.id DESC LIMIT 8');

function hero_art(array $b): string {
    if ($b['image']) return '<div class="art"><img src="' . e(upload_url($b['image'])) . '" alt=""></div>';
    return '';
}
store_header('', 'home');
?>
<div class="hero-wrap">
    <div class="hero">
      <?php if ($heroes): ?>
      <div id="heroCar" class="carousel slide" data-bs-ride="carousel" data-bs-interval="5000" data-bs-pause="hover" data-bs-wrap="true" data-bs-touch="true">
        <?php if (count($heroes) > 1): ?><div class="carousel-indicators"><?php foreach ($heroes as $i => $b): ?><button type="button" data-bs-target="#heroCar" data-bs-slide-to="<?= $i ?>" class="<?= $i ? '' : 'active' ?>" aria-label="Slide <?= $i + 1 ?>"></button><?php endforeach; ?></div><?php endif; ?>
        <div class="carousel-inner">
          <?php foreach ($heroes as $i => $b): ?>
          <div class="carousel-item <?= $i ? '' : 'active' ?>"><div class="slide <?= $b['dark_text'] ? 'dark' : '' ?> <?= $b['image'] ? 'image-slide' : '' ?>"<?= $b['image'] ? '' : ' style="background:linear-gradient(120deg,#2563eb,#1d4ed8)"' ?>><?= hero_art($b) ?></div></div>
          <?php endforeach; ?>
        </div>
        <?php if (count($heroes) > 1): ?><button class="carousel-control-prev" type="button" data-bs-target="#heroCar" data-bs-slide="prev" aria-label="Previous"><span class="carousel-control-prev-icon"></span></button>
        <button class="carousel-control-next" type="button" data-bs-target="#heroCar" data-bs-slide="next" aria-label="Next"><span class="carousel-control-next-icon"></span></button><?php endif; ?>
      </div>
      <?php else: ?><div class="slide" style="background:linear-gradient(120deg,#2563eb,#1d4ed8)"></div><?php endif; ?>
    </div>
</div>

<div class="container">
  <div class="catrow">
    <?php foreach ($topCats as $c): ?><a href="<?= url('shop.php?cat=' . $c['slug']) ?>"><span class="tile" style="--c:<?= e(hex_ok($c['color'])) ?>"><?php if ($c['image']): ?><img src="<?= e(upload_url($c['image'])) ?>" alt="" style="width:34px;height:34px;object-fit:contain"><?php else: ?><i class="bi <?= e($c['icon']) ?>"></i><?php endif; ?></span><?= e($c['name']) ?></a><?php endforeach; ?>
    <a href="<?= url('shop.php') ?>"><span class="tile" style="--c:#db2777"><i class="bi bi-grid-3x3-gap"></i></span>More Categories</a>
  </div>

  <div class="trust">
    <div><i class="bi bi-shield-check"></i><span><b>Secure Payment</b><small>100% Safe &amp; Secure</small></span></div>
    <div><i class="bi bi-truck"></i><span><b>Fast Delivery</b><small>Across Bangladesh</small></span></div>
    <div><i class="bi bi-arrow-repeat"></i><span><b>Easy Returns</b><small>7 Days Return Policy</small></span></div>
    <div><i class="bi bi-patch-check"></i><span><b>Multiple Vendors</b><small>Wide Range of Products</small></span></div>
  </div>

  <?php if ($flash): ?>
  <section class="sec flash-box">
    <div class="sec-head"><h2><i class="bi bi-lightning-charge-fill"></i> Flash Sale</h2>
      <div class="cd ms-3" data-countdown="<?= e($flashEnd) ?>">Ends in : <b data-h>00</b> : <b data-m>00</b> : <b data-s>00</b></div>
      <a class="all" href="<?= url('shop.php?view=flash') ?>">View All <i class="bi bi-arrow-right"></i></a></div>
    <div class="grid6"><?php foreach ($flash as $p) echo product_card($p, true); ?></div>
  </section>
  <?php endif; ?>

  <?php if ($trending): ?>
  <section class="sec"><div class="sec-head"><h2><i class="bi bi-fire" style="color:#f97316"></i> Trending Categories</h2><a class="all" href="<?= url('shop.php') ?>">View All <i class="bi bi-arrow-right"></i></a></div>
    <div class="trend"><?php foreach ($trending as $c): ?><a href="<?= url('shop.php?cat=' . $c['slug']) ?>"><div class="ti" style="--c:<?= e(hex_ok($c['color'])) ?>"><?php if ($c['image']): ?><img src="<?= e(upload_url($c['image'])) ?>" alt=""><?php else: ?><i class="bi <?= e($c['icon']) ?>"></i><?php endif; ?></div><?= e($c['name']) ?></a><?php endforeach; ?></div></section>
  <?php endif; ?>

  <?php if ($featured): ?>
  <section class="sec"><div class="sec-head"><h2><i class="bi bi-stars"></i> Featured Products</h2><a class="all" href="<?= url('shop.php?view=featured') ?>">View All <i class="bi bi-arrow-right"></i></a></div>
    <div class="grid6"><?php foreach ($featured as $p) echo product_card($p); ?></div></section>
  <?php endif; ?>

  <section class="sec"><div class="sec-head"><h2><span class="badge rounded-pill" style="background:#2563eb;font-size:11px">NEW</span> New Arrivals</h2><a class="all" href="<?= url('shop.php?view=new') ?>">View All <i class="bi bi-arrow-right"></i></a></div>
    <?php if ($new): ?><div class="grid8"><?php foreach ($new as $p) echo product_card($p); ?></div>
    <?php else: ?><div class="box empty"><i class="bi bi-box-seam"></i>No products yet. Sellers will add products soon.</div><?php endif; ?></section>
</div>
<?php store_footer();
