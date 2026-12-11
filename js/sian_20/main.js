/* 시안 20 메인 : 축제 아코디언 · 축제 달력 막대 · 코스 탭 · 예약 현황 · 후기 · 안내소 · 알림 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	var q = App.q, qa = App.qa, DAYS = 90;
	var fest = q('[data-fest-list]');
	fest.innerHTML = MOCK.fests.map(UI.festItem).join('');
	UI.initFest(fest);

	q('[data-cal-list]').innerHTML = MOCK.timeline.map(UI.calRow).join('');
	qa('.cal_bar').forEach(function (b) {
		b.style.setProperty('--start', (b.getAttribute('data-start') / DAYS * 100).toFixed(2) + '%');
		b.style.setProperty('--len', (Math.max(1, b.getAttribute('data-len')) / DAYS * 100).toFixed(2) + '%');
	});

	qa('[data-course]').forEach(function (p) { p.innerHTML = UI.coursePanel(MOCK.courses[p.getAttribute('data-course')]); });
	Kit.initTabs(q('[data-course-tabs]'));

	q('[data-rsv-list]').innerHTML = MOCK.exps.map(UI.rsvRow).join('');
	qa('.seat_bar').forEach(function (b) { b.style.setProperty('--fill', b.getAttribute('data-fill')); });

	q('[data-review]').innerHTML = '<p>' + Kit.esc(MOCK.review.text) + '</p><footer>' + Kit.esc(MOCK.review.who) + '</footer>';
	q('[data-center-list]').innerHTML = MOCK.centers.map(UI.centerItem).join('');
	q('[data-news-list]').innerHTML = MOCK.news.map(UI.newsCard).join('');
});
