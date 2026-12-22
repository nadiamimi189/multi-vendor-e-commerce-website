<?php
require __DIR__ . '/includes/bootstrap.php';
$sent = false;
if (is_post()) {
    $em = strtolower(trim($_POST['email'] ?? ''));
    if (!password_reset_throttle_blocked($em)) {
        insert('login_attempts', ['ip' => ip(), 'ident' => 'fp:' . $em]);
        $u = valid_email($em) ? one("SELECT * FROM users WHERE email = ? AND status = 'active'", [$em]) : null;
        if ($u) {
            $code = create_reset_code((int)$u['id'], 15);
            send_mail($u['email'], 'Your password reset verification code', email_html('Password reset verification', '<p>Hi ' . e($u['name']) . ', use this verification code to reset your password:</p><p style="font-size:28px;font-weight:700;letter-spacing:6px;color:#2563eb">' . e($code) . '</p><p>This code expires in 15 minutes. If you did not request it, ignore this email.</p>'));
            $_SESSION['password_reset_code_email'] = $u['email'];
            header('Location: ' . url('reset-password.php'));
            exit;
        }
    }
    $sent = true; // same answer whether or not the account exists
}
store_header('Forgot password');
?>
<div class="container"><div class="auth-card"><h1 class="h4 mb-1">Forgot your password?</h1><p class="text-muted mb-4">Enter your email and we will send you a 6-digit verification code.</p>
<?php if ($sent): ?><div class="alert alert-success">If an account exists for that email, a verification code is on its way. Check your inbox (and spam folder).</div><?php endif; ?>
<form method="post"><?= csrf_field() ?><div class="mb-3"><label class="form-label">Email</label><input type="email" class="form-control" name="email" required autofocus></div><button class="btn btn-primary w-100 py-2">Send verification code</button></form>
<div class="text-center small mt-3"><a href="<?= url('login.php') ?>">Back to sign in</a></div></div></div>
<?php store_footer();
