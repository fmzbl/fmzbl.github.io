(() => {
  /* Theme toggle: follows the system unless the visitor chooses otherwise. */
  var root = document.documentElement;
  var media = window.matchMedia ? window.matchMedia('(prefers-color-scheme: dark)') : null;
  function savedTheme() {
    try { return localStorage.getItem('fmzbl-theme'); } catch (e) { return null; }
  }
  function systemTheme() {
    return media && media.matches ? 'dark' : 'light';
  }
  function applyTheme(theme) {
    root.setAttribute('data-theme', theme);
    var dark = theme === 'dark';
    document.querySelectorAll('.theme').forEach(function (button) {
      var label = dark ? 'Switch to light theme' : 'Switch to dark theme';
      button.setAttribute('aria-label', label);
      button.setAttribute('title', label);
      button.setAttribute('aria-pressed', String(dark));
    });
  }
  applyTheme(savedTheme() || systemTheme());
  document.querySelectorAll('.theme').forEach(function (button) {
    button.addEventListener('click', function () {
      var next = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
      try { localStorage.setItem('fmzbl-theme', next); } catch (e) {}
      applyTheme(next);
    });
  });
  if (media) {
    var onSchemeChange = function () { if (!savedTheme()) applyTheme(systemTheme()); };
    if (media.addEventListener) media.addEventListener('change', onSchemeChange);
    else if (media.addListener) media.addListener(onSchemeChange);
  }
})();
