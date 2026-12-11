/* 가게 찾기 지도 : 업종 칩 · 핀 · 가게 목록 (같은 가게를 지도와 목록에서 함께 고름) */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon, board = document.getElementById('map_pins'), list = document.getElementById('shop_list'), chips = document.getElementById('map_chips');
	board.innerHTML = MOCK.shops.map(UI.mapPin).join('');
	App.qa('.map_pin', board).forEach(function (p, i) { p.style.setProperty('--x', MOCK.shops[i].x + '%'); p.style.setProperty('--y', MOCK.shops[i].y + '%'); });
	list.innerHTML = MOCK.shops.map(function (s) {
		return '<li data-shop="' + s.id + '"><button type="button" class="shop_row" aria-pressed="false"><span class="shop_thumb"><img src="' + UI.img(s.photo) + '" alt=""></span><span class="row_body"><span class="cate">' + e(s.cateTxt) + ' · ' + e(s.alley) + '</span><strong>' + e(s.name) + '</strong><span class="row_meta"><span>' + e(s.note) + '</span></span></span></button></li>';
	}).join('');
	function pick(id) {
		App.qa('.map_pin', board).forEach(function (p) { p.setAttribute('aria-pressed', p.getAttribute('data-shop') === id ? 'true' : 'false'); });
		App.qa('.shop_row', list).forEach(function (b) { b.setAttribute('aria-pressed', b.parentElement.getAttribute('data-shop') === id ? 'true' : 'false'); });
	}
	board.addEventListener('click', function (ev) { var p = ev.target.closest('.map_pin'); if (p) pick(p.getAttribute('data-shop')); });
	list.addEventListener('click', function (ev) { var b = ev.target.closest('.shop_row'); if (b) pick(b.parentElement.getAttribute('data-shop')); });
	chips.innerHTML = MOCK.shopCates.map(function (c, i) { return '<button type="button" class="cate_chip" data-value="' + c[0] + '" aria-pressed="' + (i === 0) + '">' + e(c[1]) + '</button>'; }).join('');
	UI.bindChips(chips, function (v) {
		App.qa('.map_pin', board).forEach(function (p) { var on = !v || p.getAttribute('data-cate') === v; p.toggleAttribute('data-dim', !on); p.tabIndex = on ? 0 : -1; });
		App.qa('li', list).forEach(function (li) { var s = UI.shop(li.getAttribute('data-shop')); li.toggleAttribute('data-dim', !!v && s.cate !== v); });
		document.getElementById('shop_count').textContent = MOCK.shops.filter(function (s) { return !v || s.cate === v; }).length;
	});
	pick(App.getParam('shop') || MOCK.shops[0].id);
});
