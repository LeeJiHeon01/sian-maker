/* 시안 2 메인 : 비주얼 탭 · 강좌 카드 슬라이드 · 맞춤 찾기 · 원데이 · 공간 · 동아리 탭 · 소식 · 알림 탭 · 관련기관 정지 버튼 */
(function () {
	'use strict';
	var M = window.MOCK;
	function g(id) { return document.getElementById(id); }
	function fill(id, html) { var el = g(id); if (el) el.innerHTML = html; return el; }

	function initFinder() {
		var pick = g('finder_pick'), list = g('finder_list'), tit = g('finder_tit');
		pick.innerHTML = M.finder.map(function (f, i) {
			return '<button type="button" data-key="' + f.key + '" aria-pressed="' + (i === 0) + '">' + Kit.icon(f.icon) + Kit.esc(f.label) + '</button>';
		}).join('');
		function show(key) {
			var f = M.finder.filter(function (x) { return x.key === key; })[0];
			tit.textContent = '「' + f.label + '」 추천 강좌';
			list.innerHTML = f.ids.map(UI.finderRow).join('');
			Kit.stagger(list);
		}
		pick.addEventListener('click', function (ev) {
			var b = ev.target.closest('button');
			if (!b) return;
			App.qa('button', pick).forEach(function (x) { x.setAttribute('aria-pressed', x === b ? 'true' : 'false'); });
			show(b.getAttribute('data-key'));
		});
		show(M.finder[0].key);
	}

	function initRoll() {
		var stop = g('roll_stop'), wrap = g('link_roll');
		if (!stop) return;
		stop.addEventListener('click', function () {
			var on = stop.getAttribute('aria-pressed') !== 'true';
			stop.setAttribute('aria-pressed', on ? 'true' : 'false');
			stop.setAttribute('aria-label', on ? '관련기관 띠 다시 흐르게' : '관련기관 띠 멈추기');
			on ? wrap.setAttribute('data-roll', 'stop') : wrap.removeAttribute('data-roll');
		});
	}

	document.addEventListener('DOMContentLoaded', function () {
		Kit.initTabs(g('visual_tabs'));
		fill('course_slides', M.slider.map(function (id) { return UI.courseCard(UI.find(id)); }).join(''));
		Kit.initSliders(document.querySelector('.main_course'));
		initFinder();
		fill('oneday_list', M.courses.filter(function (c) { return c.type === 'oneday'; })
			.sort(function (a, b) { return (a.state === 'end') - (b.state === 'end') || a.date.localeCompare(b.date); })
			.map(UI.onedayRow).join(''));
		var rooms = ['r1', 'r4', 'r6'].map(function (id) { return M.rooms.filter(function (r) { return r.id === id; })[0]; });
		fill('space_mosaic', UI.spaceTile(rooms[0], true) + '<div class="space_side">' + UI.spaceTile(rooms[1]) + UI.spaceTile(rooms[2]) + '</div>');
		var clubs = M.clubPick.map(function (id) { return M.clubs.filter(function (k) { return k.id === id; })[0]; });
		fill('club_tabs', clubs.map(UI.clubTab).join(''));
		fill('club_panels', clubs.map(UI.clubPanel).join(''));
		Kit.initTabs(g('club_tabs'));
		fill('news_cards', M.news.map(UI.newsCard).join(''));
		fill('notice_list', M.notices.slice(0, 5).map(UI.noticeRow).join(''));
		fill('data_list', M.resources.slice(0, 5).map(UI.resourceRow).join(''));
		fill('faq_list', M.faq.slice(0, 5).map(UI.faqRow).join(''));
		Kit.initTabs(g('notice_tabs'), function (tab) {
			var p = g(tab.getAttribute('aria-controls'));
			Kit.stagger(p && p.querySelector('ul'));
		});
		initRoll();
	});
})();
