/* COLLiE PETS: navegação das vitrines + barras do carrinho.
   O catálogo, preços, variantes e checkout continuam sendo responsabilidade nativa da Nuvemshop. */
(function () {
  'use strict';
  var cardSelectors = ['.js-item-product', '.item-product', '.product-item', '[data-store^="product-item-"]', '[data-product-id]'];
  function discoverGrid(viewport) {
    for (var s = 0; s < cardSelectors.length; s++) {
      var nodes = viewport.querySelectorAll(cardSelectors[s]);
      if (nodes.length < 3) continue;
      var parents = new Map();
      nodes.forEach(function (node) { var parent = node.parentElement; parents.set(parent, (parents.get(parent) || 0) + 1); });
      var bestParent = null, count = 0;
      parents.forEach(function (n, parent) { if (n > count) { count = n; bestParent = parent; } });
      if (count >= 3) return bestParent;
    }
    return null;
  }
  function initShelves() {
    document.querySelectorAll('.cp-shelf__viewport').forEach(function (viewport) {
      if (viewport.dataset.cpInitialized === '1') return;
      var grid = discoverGrid(viewport);
      if (!grid) return;
      grid.classList.add('cp-shelf__grid');
      viewport.dataset.cpInitialized = '1';
    });
  }
  function formatMoney(cents) { return (Math.max(0, cents) / 100).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' }); }
  function escapeHtml(s) { return String(s).replace(/[&<>"']/g, function (c) { return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]; }); }
  // Targets and wording come from data-* attributes written by snippets/cart/collie-rewards.tpl (theme settings).
  function updateRewards(totalCents) {
    var total = Number(totalCents);
    if (!Number.isFinite(total) || total < 0) return;
    var shown = String(Math.round(total));
    document.querySelectorAll('[data-cp-rewards]').forEach(function (group) {
      if (group.getAttribute('data-cart-total-cents') === shown) return;
      group.setAttribute('data-cart-total-cents', shown);
      group.querySelectorAll('[data-cp-reward]').forEach(function (reward) {
        var target = Number(reward.getAttribute('data-target'));
        if (!Number.isFinite(target) || target <= 0) return;
        var label = reward.querySelector('[data-cp-label]');
        var bar = reward.querySelector('[data-cp-bar]');
        if (!label || !bar) return;
        var remaining = Math.max(0, target - total);
        label.innerHTML = remaining === 0
          ? '<strong>' + escapeHtml(reward.getAttribute('data-done') || '') + '</strong>'
          : 'Faltam <strong>' + formatMoney(remaining) + '</strong> para ganhar <strong>' + escapeHtml(reward.getAttribute('data-label') || '') + '</strong>';
        var pct = remaining === 0 ? 100 : Math.min(100, Math.max(0, Math.round((total / target) * 100)));
        bar.style.width = pct + '%';
        bar.parentElement.setAttribute('aria-valuenow', String(pct));
        reward.classList.toggle('is-complete', remaining === 0);
      });
    });
  }
  document.addEventListener('click',function(e){
    var button=e.target.closest('[data-cp-scroll]');if(!button)return;
    var section=button.closest('.cp-shelf');if(!section)return;
    var viewport=section.querySelector('[data-cp-viewport]');if(!viewport)return;
    var card=viewport.querySelector('.cp-shelf__grid>*');
    var gap=card ? parseFloat(getComputedStyle(card.parentElement).columnGap)||0 : 0;
    var step=card ? viewport.clientWidth+gap : viewport.clientWidth*.8;
    viewport.scrollBy({left:(button.dataset.cpScroll==='next'?1:-1)*step,behavior:'smooth'});
  });
  document.addEventListener('collie:cart-updated',function(event){
    if(event.detail && typeof event.detail.totalCents !== 'undefined')updateRewards(event.detail.totalCents);
  });
  window.CollieRewards={update:updateRewards};
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',initShelves);else initShelves();
  // Produtos podem ser re-renderizados após alterações no editor.
  if(document.body){
    var queued=false;
    new MutationObserver(function(){if(queued)return;queued=true;requestAnimationFrame(function(){queued=false;initShelves();});})
      .observe(document.body,{subtree:true,childList:true});
  }
})();

/* The installed Ipanema cart exposes cart.total on .js-subtotal-price[data-priceraw]. */
(function () {
  function syncCartTotal() {
    if (!window.CollieRewards) return;
    var node = document.querySelector('.js-subtotal-price[data-priceraw]');
    if (!node) return;
    var total = Number(node.getAttribute('data-priceraw'));
    if (Number.isFinite(total) && total >= 0) window.CollieRewards.update(total);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', syncCartTotal);
  else syncCartTotal();
  if (document.body) {
    new MutationObserver(syncCartTotal).observe(document.body, {
      subtree: true,
      attributes: true,
      attributeFilter: ['data-priceraw']
    });
  }
})();

/* Pop-up: copy the coupon code. */
document.addEventListener('click', function (e) {
  var btn = e.target.closest('.js-cp-copy');
  if (!btn) return;
  var code = btn.getAttribute('data-code') || '';
  var done = function () { var t = btn.textContent; btn.textContent = btn.getAttribute('data-done') || 'OK'; setTimeout(function () { btn.textContent = t; }, 2000); };
  if (navigator.clipboard && navigator.clipboard.writeText) navigator.clipboard.writeText(code).then(done, function () {});
  else { var i = document.createElement('input'); i.value = code; document.body.appendChild(i); i.select(); try { document.execCommand('copy'); done(); } catch (err) {} i.remove(); }
});
