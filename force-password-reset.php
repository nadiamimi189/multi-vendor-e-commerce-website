<?php
require __DIR__ . '/includes/bootstrap.php';

$userId = (int)($_SESSION['password_reset_user'] ?? 0);
$role = (string)($_SESSION['password_reset_role'] ?? '');
$roles = ['admin', 'vendor', 'customer'];
$u = in_array($role, $roles, true) && $userId
    ? one("SELECT * FROM users WHERE id = ? AND role = ? AND status = 'active' AND password_reset_required = 1", [$userId, $role])
    : null;

if (!$u) {
    unset($_SESSION['password_reset_user'], $_SESSION['password_reset_role'], $_SESSION['password_reset_next']);
    redirect('login.php');
}

$err = '';
if (is_post()) {
    if (($_POST['action'] ?? '') === 'logout') {
        unset($_SESSION['password_reset_user'], $_SESSION['password_reset_role'], $_SESSION['password_reset_next'], $_SESSION['uid']);
        session_regenerate_id(true);
        redirect($role === 'admin' ? 'admin/login.php' : ($role === 'vendor' ? 'vendor/login.php' : 'login.php'));
    }

    $pw = (string)($_POST['password'] ?? '');
    if ($e = strong_password($pw)) $err = $e;
    elseif (strlen($pw) > 128) $err = 'Password must be 128 characters or fewer.';
    elseif ($pw !== ($_POST['password2'] ?? '')) $err = 'Passwords do not match.';
    elseif (password_verify($pw, $u['password_hash'])) $err = 'Choose a password different from your current password.';
    else {
        update('users', ['password_hash' => password_hash($pw, PASSWORD_DEFAULT), 'password_reset_required' => 0, 'last_login' => now()], 'id = ? AND password_reset_required = 1', [$userId]);
        q('DELETE FROM login_attempts WHERE ident = ?', [strtolower($u['email'])]);
        log_activity('password_reset', 'Required password change completed', $userId, $role);
        $next = (string)($_SESSION['password_reset_next'] ?? '');
        login_session($role, $userId);
        flash('success', 'Your password has been updated.');
        $target = $role === 'admin' ? 'admin/index.php' : ($role === 'vendor' ? 'vendor/index.php' : ($next !== '' ? $next : 'customer/account.php'));
        redirect($target);
    }
}

$title = $role === 'admin' ? 'Super Admin' : ($role === 'vendor' ? 'Seller' : 'Customer');
?>
<!doctype html>
<html lang="en"><head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Update password — <?= e(site_name()) ?></title>
<link rel="icon" type="image/png" href="<?= e(upload_url(setting('site_logo', 'mimshop-logo.png'))) ?>?v=2">
<link rel="stylesheet" href="<?= asset('vendor/bootstrap/bootstrap.min.css') ?>">
<link rel="stylesheet" href="<?= asset('vendor/icons/bootstrap-icons.min.css') ?>">
<link rel="stylesheet" href="<?= asset('css/panel.css') ?>?v=8">
<style>
  .auth-wrap{background:linear-gradient(135deg,#eff6ff 0%,#ffffff 60%,#dbeafe 100%)}
  .auth-box{max-width:430px;border:1px solid #dbeafe;box-shadow:0 20px 55px rgba(37,99,235,.16)}
  .forced-reset-brand{padding-bottom:22px;border-bottom:1px solid #e8efff;margin-bottom:22px;text-align:center}
  .forced-reset-brand .site-brand-logo{width:72px;height:72px;max-width:72px;max-height:72px;object-fit:contain;border-radius:16px;border:1px solid #dbeafe;background:#fff;padding:5px;box-shadow:0 8px 22px rgba(37,99,235,.12)}
  .forced-reset-brand .brand-mark{width:72px;height:72px;border-radius:16px;font-size:34px;box-shadow:0 8px 22px rgba(37,99,235,.18)}
  .forced-reset-brand-name{font-size:20px;font-weight:750;line-height:1.1;margin-top:10px;color:#1e293b}
  .forced-reset-role{font-size:12.5px;color:#64748b;margin-top:4px}
  .forced-reset-heading{text-align:center}
  .password-strength{height:5px;background:#e5e7eb;border-radius:99px;overflow:hidden}
  .password-strength span{display:block;height:100%;width:0;background:#dc2626;transition:width .2s,background .2s}
  .password-rule{color:#6b7280}.password-rule.ok{color:#16a34a}.password-rule i{width:18px;display:inline-block}
  #passwordMatch.match{color:#16a34a}#passwordMatch.mismatch{color:#dc2626}
  @media(max-width:480px){.auth-wrap{padding:16px}.auth-box{padding:24px 20px}.forced-reset-brand .site-brand-logo,.forced-reset-brand .brand-mark{width:64px;height:64px}}
</style>
</head><body class="panel"><div class="auth-wrap"><div class="auth-box">
  <div class="forced-reset-brand">
    <?= site_brand_mark() ?>
    <div class="forced-reset-brand-name"><?= e(site_name()) ?></div>
    <div class="forced-reset-role"><?= e($title) ?> account security</div>
  </div>
  <h1 class="h4 forced-reset-heading">Choose a new password</h1>
  <p class="text-muted text-center">Update your password before continuing.<br><span class="small"><?= e($u['email']) ?></span></p>
  <?php if ($err): ?><div class="alert alert-danger py-2"><?= e($err) ?></div><?php endif; ?>
  <form method="post"><?= csrf_field() ?>
    <div class="mb-3"><label class="form-label" for="new-password">New password</label><input id="new-password" type="password" class="form-control" name="password" minlength="8" maxlength="128" required autofocus autocomplete="new-password" aria-describedby="passwordRules">
      <div class="password-strength mt-2"><span id="strengthBar"></span></div>
      <div id="passwordRules" class="mt-2 small">
        <div class="password-rule" id="ruleLength"><i class="bi bi-circle"></i>At least 8 characters</div>
        <div class="password-rule" id="ruleLetters"><i class="bi bi-circle"></i>Contains letters</div>
        <div class="password-rule" id="ruleNumbers"><i class="bi bi-circle"></i>Contains numbers</div>
      </div>
    </div>
    <div class="mb-3"><label class="form-label" for="confirm-password">Confirm new password</label><input id="confirm-password" type="password" class="form-control" name="password2" minlength="8" maxlength="128" required autocomplete="new-password">
      <div id="passwordMatch" class="small mt-2" aria-live="polite"></div>
    </div>
    <button id="updatePasswordButton" class="btn btn-primary w-100 py-2" disabled>Update password and continue</button>
  </form>
  <form method="post" class="text-center mt-3"><?= csrf_field() ?><input type="hidden" name="action" value="logout"><button type="submit" class="btn btn-link btn-sm">Sign out</button></form>
  <div class="text-center small"><a href="<?= url('forgot-password.php') ?>">Forgot your current password?</a></div>
</div></div>
<script src="<?= asset('vendor/bootstrap/bootstrap.bundle.min.js') ?>"></script>
<script src="<?= asset('js/password-toggle.js') ?>?v=1"></script>
<script>
(function(){
  var password=document.getElementById('new-password'),confirmPassword=document.getElementById('confirm-password'),button=document.getElementById('updatePasswordButton'),match=document.getElementById('passwordMatch'),bar=document.getElementById('strengthBar');
  var rules=[
    ['ruleLength',function(v){return v.length>=8;}],
    ['ruleLetters',function(v){return /[A-Za-z]/.test(v);}],
    ['ruleNumbers',function(v){return /\d/.test(v);}]
  ];
  function update(){
    var v=password.value||'',count=0;
    rules.forEach(function(r){var ok=r[1](v),el=document.getElementById(r[0]),icon=el.querySelector('i');el.classList.toggle('ok',ok);icon.className=ok?'bi bi-check-circle-fill':'bi bi-circle';if(ok)count++;});
    bar.style.width=Math.min(100,(v.length?20:0)+count*20+(/[A-Z]/.test(v)&&/[a-z]/.test(v)?20:0))+'%';
    bar.style.background=count===3?(v.length>=12?'#16a34a':'#2563eb'):'#dc2626';
    if(confirmPassword.value){var same=v===confirmPassword.value;match.textContent=same?'Passwords match':'Passwords do not match';match.className='small mt-2 '+(same?'match':'mismatch');confirmPassword.setCustomValidity(same?'':'Passwords do not match');}else{match.textContent='';match.className='small mt-2';confirmPassword.setCustomValidity('');}
    button.disabled=!(count===3&&confirmPassword.value!==''&&v===confirmPassword.value);
  }
  password.addEventListener('input',update);confirmPassword.addEventListener('input',update);update();
})();
</script>
</body></html>
