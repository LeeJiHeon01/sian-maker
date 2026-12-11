/* 시안 3 메인 : 지도 핀(업종 거르기 · 가게 카드) · 공고 표 · 자금 탭 · 골목 · 교육 타임라인 · 성공 가게 · 상담 빈 시간 · 알림 */
(function () {
	'use strict';
	var M = window.MOCK;
	function g(id) { return document.getElementById(id); }
	function fill(id, html) { var el = g(id); if (el) el.innerHTML = html; return el; }

	/* 지도 : 핀 · 업종 칩 · 가게 카드 */
	function initMap() {
		var board = g('map_pins'), card = g('shop_card'), chips = g('map_chips');
		/* 골목 안 다른 가게 (장식 점) : 골목 칸 안에 고르게 */
		var areas = [[8, 14, 22, 26], [42, 58, 24, 18], [60, 12, 26, 26]], dots = '';
		areas.forEach(function (a, n) {
			for (var i = 0; i < 12; i++) {
				var x = a[0] + 2 + ((i * 37 + n * 11) % 100) / 100 * a[2], y = a[1] + 3 + ((i * 53 + n * 17) % 100) / 100 * a[3];
				dots += '<span class="map_dot" aria-hidden="true" data-x="' + x.toFixed(1) + '" data-y="' + y.toFixed(1) + '"></span>';
			}
		});
		board.innerHTML = dots + M.shops.map(UI.mapPin).join('');
		App.qa('.map_dot', board).forEach(function (d) {
			d.style.setProperty('--x', d.getAttribute('data-x') + '%');
			d.style.setProperty('--y', d.getAttribute('data-y') + '%');
		});
		App.qa('.map_pin', board).forEach(function (p, i) {
			p.style.setProperty('--x', M.shops[i].x + '%');
			p.style.setProperty('--y', M.shops[i].y + '%');
		});
		function pick(id) {
			App.qa('.map_pin', board).forEach(function (p) { p.setAttribute('aria-pressed', p.getAttribute('data-shop') === id ? 'true' : 'false'); });
			card.setAttribute('data-state', 'closed');
			card.innerHTML = UI.shopCard(UI.shop(id));
			requestAnimationFrame(function () { card.setAttribute('data-state', 'open'); });
		}
		board.addEventListener('click', function (ev) { var p = ev.target.closest('.map_pin'); if (p) pick(p.getAttribute('data-shop')); });
		chips.innerHTML = M.shopCates.map(function (c, i) {
			return '<button type="button" class="map_chip" data-value="' + c[0] + '" aria-pressed="' + (i === 0) + '">' + Kit.esc(c[1]) + '</button>';
		}).join('');
		chips.addEventListener('click', function (ev) {
			var b = ev.target.closest('.map_chip');
			if (!b) return;
			var v = b.getAttribute('data-value');
			App.qa('.map_chip', chips).forEach(function (x) { x.setAttribute('aria-pressed', x === b ? 'true' : 'false'); });
			var first = null;
			App.qa('.map_pin', board).forEach(function (p) {
				var on = !v || p.getAttribute('data-cate') === v;
				p.toggleAttribute('data-dim', !on);
				p.tabIndex = on ? 0 : -1;
				if (on && !first) first = p;
			});
			if (first) pick(first.getAttribute('data-shop'));
		});
		pick(M.shops[0].id);
	}

	document.addEventListener('DOMContentLoaded', function () {
		initMap();
		fill('biz_rows', M.biz.map(UI.bizRow).join(''));
		fill('fund_tabs', M.funds.map(UI.fundTab).join(''));
		fill('fund_panels', M.funds.map(UI.fundPanel).join(''));
		Kit.initTabs(g('fund_tabs'));
		fill('alley_list', M.alleys.map(UI.alleyRow).join(''));
		var edu = fill('edu_line', M.edus.map(UI.eduNode).join(''));
		Kit.stagger(edu);
		fill('story_mosaic', UI.storyTile(M.stories[0], true) + '<div class="story_side">' + UI.storyTile(M.stories[1]) + UI.storyTile(M.stories[2]) + '</div>');
		fill('slot_list', M.slots.map(UI.slotRow).join(''));
		fill('notice_list', M.notices.slice(0, 4).map(UI.listRow).join(''));
		fill('file_list', M.resources.slice(0, 4).map(UI.listRow).join(''));
		fill('faq_list', M.faq.slice(0, 4).map(UI.listRow).join(''));
	});
})();
