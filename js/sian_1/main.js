/* 시안 1 메인 : 이번 주 달력(요일 탭 · 주 넘기기) · 모집 강좌 · 공간 현황 · 공지 · 자료 · 이야기 슬라이드를 그린다. */
(function () {
	'use strict';
	var M = window.MOCK;

	function renderWeek(wi, focusTab) {
		var w = M.weeks[wi];
		var days = document.getElementById('cal_days');
		var panels = document.getElementById('cal_panels');
		var range = document.getElementById('cal_range');
		if (!days || !panels) return;
		range.textContent = w.range;
		days.innerHTML = w.days.map(function (d, i) { return UI.calDay(d, i, wi); }).join('');
		panels.innerHTML = w.days.map(function (d, i) { return UI.calPanel(d, i, wi); }).join('');
		var start = 0;
		w.days.forEach(function (d, i) { if (d.today) start = i; });
		var tabs = Kit.initTabs(days, function (tab) {
			var p = document.getElementById(tab.getAttribute('aria-controls'));
			Kit.stagger(p && p.querySelector('.cal_list'));
		});
		tabs.select(days.children[start], !!focusTab);
		document.getElementById('cal_prev').disabled = wi === 0;
		document.getElementById('cal_next').disabled = wi === M.weeks.length - 1;
	}

	function initWeek() {
		var wi = 0;
		var prev = document.getElementById('cal_prev'), next = document.getElementById('cal_next');
		if (!prev) return;
		function move(n, btn) {
			wi = n;
			var edge = n === 0 || n === M.weeks.length - 1;
			var run = function () {
				renderWeek(wi);
				if (edge) (btn === prev ? next : prev).focus();
			};
			if (document.startViewTransition && !App.reduceMotion.matches) document.startViewTransition(run);
			else run();
		}
		prev.addEventListener('click', function () { if (wi > 0) move(wi - 1, prev); });
		next.addEventListener('click', function () { if (wi < M.weeks.length - 1) move(wi + 1, next); });
		renderWeek(0);
	}

	function fill(id, html) {
		var el = document.getElementById(id);
		if (el) el.innerHTML = html;
		return el;
	}

	document.addEventListener('DOMContentLoaded', function () {
		initWeek();
		var open = M.courses.filter(function (c) { return c.type === 'regular' && c.state !== 'end' && c.id !== 'c201'; }).slice(0, 5);
		var list = fill('course_list', open.map(UI.mainCourseRow).join(''));
		Kit.stagger(list);
		fill('space_rows', M.rooms.map(UI.spaceRow).join(''));
		fill('notice_list', M.notices.slice(0, 5).map(UI.noticeRow).join(''));
		fill('data_list', M.resources.slice(0, 5).map(UI.resourceRow).join(''));
		fill('story_slides', M.stories.map(UI.storySlide).join(''));
		Kit.initSliders(document.querySelector('.main_story'));
	});
})();
