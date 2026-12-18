/* MUTO clinical product page: gallery, plan selection, sticky bar, figure reveal. */
(function () {
  function initBuy(root) {
    if (root.dataset.ready) return;
    root.dataset.ready = '1';

    /* Gallery: scroll-snap track, arrows, thumbnails as a tablist */
    var track = root.querySelector('[data-cl-track]');
    var thumbs = [].slice.call(root.querySelectorAll('[data-cl-thumb]'));
    var idxEl = root.querySelector('[data-cl-idx]');
    var slides = track ? [].slice.call(track.children) : [];
    var cur = 0;
    function mark(i) {
      cur = i;
      if (idxEl) idxEl.textContent = i + 1;
      thumbs.forEach(function (t, k) {
        t.setAttribute('aria-selected', k === i ? 'true' : 'false');
        t.tabIndex = k === i ? 0 : -1;
      });
      slides.forEach(function (s, k) {
        if (k === i) { s.removeAttribute('aria-hidden'); s.inert = false; return; }
        s.setAttribute('aria-hidden', 'true');
        s.inert = true;
        var vd = s.querySelector('video');
        if (vd) vd.pause();
      });
    }
    function go(i) {
      if (!slides.length) return;
      i = (i + slides.length) % slides.length;
      track.scrollTo({ left: slides[i].offsetLeft, behavior: 'smooth' });
      mark(i);
    }
    if (track && slides.length) {
      var t0;
      track.addEventListener('scroll', function () {
        clearTimeout(t0);
        t0 = setTimeout(function () {
          var i = Math.round(track.scrollLeft / track.clientWidth);
          if (i !== cur) mark(i);
        }, 80);
      }, { passive: true });
      mark(0);
    }
    var pv = root.querySelector('[data-cl-prev]');
    var nx = root.querySelector('[data-cl-next]');
    if (pv) pv.addEventListener('click', function () { go(cur - 1); });
    if (nx) nx.addEventListener('click', function () { go(cur + 1); });
    thumbs.forEach(function (t, k) {
      t.addEventListener('click', function () { go(k); });
      t.addEventListener('keydown', function (e) {
        var keys = { ArrowRight: k + 1, ArrowLeft: k - 1, Home: 0, End: thumbs.length - 1 };
        if (!(e.key in keys)) return;
        e.preventDefault();
        var j = (keys[e.key] + thumbs.length) % thumbs.length;
        thumbs[j].focus();
        go(j);
      });
    });

    /* Plans: one selection drives the cart line, the button, the per-plan copy and the sticky bar */
    var cards = [].slice.call(root.querySelectorAll('[data-cl-plan]'));
    var idIn = root.querySelector('[data-cl-id]');
    var spIn = root.querySelector('[data-cl-sp]');
    var cta = root.querySelector('[data-cl-cta]');
    var ctaPrice = root.querySelector('[data-cl-cta-price]');
    var note = root.querySelector('[data-cl-preview-note]');
    var sBtn = root.querySelector('[data-cl-sticky-btn]');
    var sPlan = root.querySelector('[data-cl-sticky-plan]');
    function choose(card) {
      var n = card.getAttribute('data-cl-plan');
      var preview = card.hasAttribute('data-preview');
      var price = card.getAttribute('data-price');
      var tail = price ? ' \u00b7 ' + price : '';
      cards.forEach(function (c) { c.classList.toggle('is-selected', c === card); });
      root.querySelectorAll('[data-cl-for]').forEach(function (d) {
        d.hidden = d.getAttribute('data-cl-for') !== n;
      });
      root.querySelectorAll('[data-cl-plans-for]').forEach(function (r) {
        var list = (r.getAttribute('data-cl-plans-for') ? r.getAttribute('data-cl-plans-for') : '').split(/\s+/).filter(Boolean);
        r.hidden = list.length > 0 && list.indexOf(n) === -1;
      });
      if (!preview && idIn && spIn) {
        idIn.value = card.getAttribute('data-variant');
        var sp = card.getAttribute('data-selling-plan');
        spIn.value = sp ? sp : '';
        spIn.disabled = !sp;
      }
      if (ctaPrice) ctaPrice.textContent = tail;
      if (cta) cta.disabled = preview;
      if (sBtn) sBtn.disabled = preview;
      if (note) note.hidden = !preview;
      if (sPlan) sPlan.textContent = card.getAttribute('data-name') + tail;
    }
    cards.forEach(function (c) {
      var input = c.querySelector('input');
      input.addEventListener('change', function () { if (input.checked) choose(c); });
    });

    /* Sticky bar: on once the main button has scrolled above the viewport */
    var bar = root.querySelector('[data-cl-sticky]');
    if (bar && cta && 'IntersectionObserver' in window) {
      new IntersectionObserver(function (es) {
        es.forEach(function (e) {
          var past = !e.isIntersecting && e.boundingClientRect.top < 0;
          bar.classList.toggle('is-on', past);
          bar.setAttribute('aria-hidden', past ? 'false' : 'true');
          if (sBtn) sBtn.tabIndex = past ? 0 : -1;
        });
      }).observe(cta);
    }
  }

  /* Evidence bars grow to their value when they come into view */
  function initBars() {
    var bars = [].slice.call(document.querySelectorAll('[data-cl-bar]:not([data-done])'));
    if (!bars.length) return;
    var reduce = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    function show(b) { b.setAttribute('data-done', '1'); b.style.transform = 'scaleX(' + b.getAttribute('data-cl-bar') + ')'; }
    if (reduce) { bars.forEach(show); return; }
    if (!('IntersectionObserver' in window)) { bars.forEach(show); return; }
    bars.forEach(function (b) { b.style.transform = 'scaleX(0)'; });
    var io = new IntersectionObserver(function (es) {
      es.forEach(function (e) { if (e.isIntersecting) { show(e.target); io.unobserve(e.target); } });
    }, { threshold: 0.4 });
    bars.forEach(function (b) { io.observe(b); });
  }

  function init() {
    document.querySelectorAll('[data-cl-buy]').forEach(initBuy);
    initBars();
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', init);
  else init();
  document.addEventListener('shopify:section:load', init);
})();
