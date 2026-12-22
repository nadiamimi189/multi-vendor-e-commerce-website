<?php
require __DIR__ . '/includes/bootstrap.php';
$raw = input('token');
$t = $raw !== '' ? find_token($raw) : null;
$codeEmail = (string)($_SESSION['password_reset_code_email'] ?? '');
$code = trim((string)($_POST['code'] ?? input('code')));
$codeToken = $raw === '' && $codeEmail !== '' ? find_reset_code($codeEmail, $code) : null;
$err = '';
$done = false;

if (is_post()) {
    if ($t) {
        $pw = (string)($_POST['password'] ?? '');
        if ($e = strong_password($pw)) $err = $e;
        elseif ($pw !== ($_POST['password2'] ?? '')) $err = 'Passwords do not match.';
        else {
            update('users', ['password_hash' => password_hash($pw, PASSWORD_DEFAULT), 'password_reset_required' => 0], 'id = ?', [$t['user_id']]);
            update('password_tokens', ['used_at' => now()], 'id = ?', [$t['id']]);
            log_activity('password_set', $t['purpose'], (int)$t['user_id'], $t['role']);
            $done = true;
        }
    } elseif ($codeEmail !== '') {
        if (!$codeToken) {
            insert('login_attempts', ['ip' => ip(), 'ident' => 'fp-code:' . strtolower($codeEmail)]);
            $err = reset_code_throttle_blocked($codeEmail) ? 'Too many incorrect codes. Please wait 15 minutes before trying again.' : 'The verification code is invalid or expired.';
        }
        else {
            $pw = (string)($_POST['password'] ?? '');
            if ($e = strong_password($pw)) $err = $e;
            elseif ($pw !== ($_POST['password2'] ?? '')) $err = 'Passwords do not match.';
            else {
                update('users', ['password_hash' => password_hash($pw, PASSWORD_DEFAULT), 'password_reset_required' => 0], 'id = ?', [$codeToken['user_id']]);
                update('password_tokens', ['used_at' => now()], 'id = ?', [$codeToken['id']]);
                q('DELETE FROM login_attempts WHERE ident IN (?, ?)', ['fp:' . strtolower($codeEmail), 'fp-code:' . strtolower($codeEmail)]);
                q('DELETE FROM login_attempts WHERE ident = ?', [strtolower($codeEmail)]);
                log_activity('password_set', 'reset', (int)$codeToken['user_id'], $codeToken['role']);
                unset($_SESSION['password_reset_code_email']);
                $done = true;
            }
        }
    } else {
        $err = 'Please request a new verification code.';
    }
}
$loginUrl = $t ? ($t['role'] === 'customer' ? 'login.php' : $t['role'] . '/login.php') : ($codeToken ? ($codeToken['role'] === 'customer' ? 'login.php' : $codeToken['role'] . '/login.php') : 'login.php');
$setup = $t && $t['purpose'] === 'setup';
store_header($setup ? 'Set your password' : 'Reset password');
?>
<div class="container"><div class="auth-card">
<?php if ($done): ?><div class="text-center"><div class="display-4 text-success"><i class="bi bi-check-circle-fill"></i></div><h1 class="h4"><?= $setup ? 'Your account is ready' : 'Password updated' ?></h1><p class="text-muted">You can now sign in with your new password.</p><a class="btn btn-primary" href="<?= url($loginUrl) ?>">Sign in</a></div>
<?php elseif ($raw !== '' && !$t): ?><div class="text-center"><div class="display-4 text-danger"><i class="bi bi-x-circle-fill"></i></div><h1 class="h4">This link is not valid</h1><p class="text-muted">It may have expired or been used already. Request a new one.</p><a class="btn btn-primary" href="<?= url('forgot-password.php') ?>">Request new code</a></div>
<?php elseif ($t): ?><h1 class="h4 mb-1"><?= $setup ? 'Welcome aboard! Set your password' : 'Choose a new password' ?></h1><p class="text-muted mb-4">For <?= e($t['email']) ?></p>
<?php if ($err): ?><div class="alert alert-danger py-2"><?= e($err) ?></div><?php endif; ?>
<form method="post"><?= csrf_field() ?><input type="hidden" name="token" value="<?= e($raw) ?>">
  <div class="mb-3"><label class="form-label">New password</label><input type="password" class="form-control" name="password" minlength="8" required autofocus><div class="text-muted small">At least 8 characters with letters and numbers.</div></div>
  <div class="mb-3"><label class="form-label">Confirm password</label><input type="password" class="form-control" name="password2" required></div>
  <button class="btn btn-primary w-100 py-2"><?= $setup ? 'Activate my account' : 'Update password' ?></button></form>
<?php elseif ($codeEmail !== ''): ?><h1 class="h4 mb-1">Enter verification code</h1><p class="text-muted mb-4">A 6-digit code was sent to <?= e($codeEmail) ?>. It expires in 15 minutes.</p>
<?php if ($err): ?><div class="alert alert-danger py-2"><?= e($err) ?></div><?php endif; ?>
<form method="post"><?= csrf_field() ?>
  <div class="mb-3"><label class="form-label">Verification code</label><input type="text" inputmode="numeric" pattern="[0-9]{6}" maxlength="6" class="form-control" name="code" value="<?= e($code) ?>" required autofocus></div>
  <div class="mb-3"><label class="form-label">New password</label><input type="password" class="form-control" name="password" minlength="8" required><div class="text-muted small">At least 8 characters with letters and numbers.</div></div>
  <div class="mb-3"><label class="form-label">Confirm password</label><input type="password" class="form-control" name="password2" required></div>
  <button class="btn btn-primary w-100 py-2">Verify code and update password</button></form>
  <div class="text-center small mt-3"><a href="<?= url('forgot-password.php') ?>">Send a new code</a></div>
<?php else: ?><div class="text-center"><h1 class="h4">Verification required</h1><p class="text-muted">Request a password reset code first.</p><a class="btn btn-primary" href="<?= url('forgot-password.php') ?>">Forgot password</a></div><?php endif; ?>
</div></div>
<?php store_footer();
