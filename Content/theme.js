/* V14.8 theme switcher: light / dark, remembered per browser. Load in <head> (before paint). */
(function () {
  var KEY = 'vps-theme', root = document.documentElement, t = null;
  try { t = localStorage.getItem(KEY); } catch (e) { }
  if (t !== 'light' && t !== 'dark') {
    t = (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) ? 'dark' : 'light';
  }
  root.setAttribute('data-theme', t);
  document.addEventListener('click', function (ev) {
    var b = ev.target.closest ? ev.target.closest('[data-theme-toggle]') : null;
    if (!b) return;
    ev.preventDefault();
    var n = root.getAttribute('data-theme') === 'dark' ? 'light' : 'dark';
    root.setAttribute('data-theme', n);
    try { localStorage.setItem(KEY, n); } catch (e) { }
  });
})();
