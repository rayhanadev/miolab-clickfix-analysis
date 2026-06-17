(function () {
  var link = document.getElementById('main-styles');
  if (!link) return;

  var tried = false;

  function injectCss(text) {
    if (!text || document.querySelector('style[data-fallback-styles="1"]')) return;
    var st = document.createElement('style');
    st.setAttribute('data-fallback-styles', '1');
    st.textContent = text;
    document.head.appendChild(st);
  }

  function fetchCss(url) {
    return fetch(url, { cache: 'no-store' }).then(function (r) {
      if (!r.ok) throw new Error('HTTP ' + r.status);
      return r.text();
    });
  }

  function retryLoad() {
    if (tried) return;
    tried = true;

    var t = Date.now();
    fetchCss('/styles.css?v=20260421a&retry=' + t)
      .catch(function () { return fetchCss('/styles.css?retry=' + t); })
      .then(injectCss)
      .catch(function () { /* keep unstyled if network fully broken */ });
  }

  link.addEventListener('error', retryLoad);

  setTimeout(function () {
    try {
      var hasCss = false;
      for (var i = 0; i < document.styleSheets.length; i++) {
        var href = document.styleSheets[i].href || '';
        if (href.indexOf('/styles.css') !== -1) { hasCss = true; break; }
      }
      if (!hasCss) retryLoad();
    } catch (e) {
      retryLoad();
    }
  }, 1200);
})();
