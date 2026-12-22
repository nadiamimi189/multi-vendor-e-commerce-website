(function () {
  var style = document.createElement('style');
  style.textContent = '.password-toggle-wrap{position:relative}.password-toggle-wrap>.form-control{padding-right:44px}.password-toggle-btn{position:absolute;right:10px;top:50%;transform:translateY(-50%);border:0;background:transparent;color:#6b7280;padding:4px 6px;line-height:1}.password-toggle-btn:hover,.password-toggle-btn:focus{color:#2563eb}.password-toggle-btn:focus-visible{outline:2px solid #2563eb;outline-offset:2px;border-radius:4px}';
  document.head.appendChild(style);

  document.querySelectorAll('input[type="password"]').forEach(function (input) {
    if (input.dataset.passwordToggleReady) return;
    input.dataset.passwordToggleReady = '1';

    var wrap = document.createElement('div');
    wrap.className = 'password-toggle-wrap';
    input.parentNode.insertBefore(wrap, input);
    wrap.appendChild(input);

    var button = document.createElement('button');
    button.type = 'button';
    button.className = 'password-toggle-btn';
    button.setAttribute('aria-label', 'Show password');
    button.setAttribute('title', 'Show password');
    button.innerHTML = '<i class="bi bi-eye" aria-hidden="true"></i>';

    button.addEventListener('click', function () {
      var show = input.type === 'password';
      input.type = show ? 'text' : 'password';
      var icon = button.querySelector('i');
      icon.className = show ? 'bi bi-eye-slash' : 'bi bi-eye';
      button.setAttribute('aria-label', show ? 'Hide password' : 'Show password');
      button.setAttribute('title', show ? 'Hide password' : 'Show password');
    });

    wrap.appendChild(button);
  });
})();
