/* 시안 18 메인 : 공고 표 거르기 · 분야 아코디언(사진 바뀜) · 현황 · 교육 미리보기 · 입주기업 · 알림 탭 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	var q = App.q, qa = App.qa;

	/* 사업공고 : 상태 칩으로 거르기 */
	var tbody = q('[data-biz-list]');
	var FILTER = {
		all: function () { return true; },
		ing: function (n) { return n.state === 'ing'; },
		due: function (n) { return n.dday !== null && n.dday <= 7; },
		soon: function (n) { return n.state === 'soon'; },
		end: function (n) { return n.state === 'end'; }
	};
	function drawBiz(key) {
		tbody.innerHTML = MOCK.notices.filter(FILTER[key]).map(UI.bizRow).join('');
		Kit.stagger(tbody);
	}
	qa('[data-biz-filter] .cate_chip').forEach(function (chip, i, all) {
		chip.addEventListener('click', function () {
			all.forEach(function (c) { c.setAttribute('aria-pressed', c === chip ? 'true' : 'false'); });
			drawBiz(chip.getAttribute('data-filter'));
		});
	});
	drawBiz('all');

	/* 기업지원사업 : 하나만 열리는 아코디언, 연 분야의 사진으로 바뀜 */
	var supList = q('[data-sup-list]'), photo = q('[data-sup-photo]'), cap = q('[data-sup-cap]');
	supList.innerHTML = MOCK.fields.map(UI.supItem).join('');
	UI.initAccordion(supList, function (b) {
		var name = b.getAttribute('data-name');
		photo.setAttribute('data-state', 'closed');
		setTimeout(function () {
			photo.src = Kit.imgPath(b.getAttribute('data-photo'));
			photo.alt = name + ' 장면';
			cap.innerHTML = '<span>' + b.getAttribute('data-no') + '</span>' + Kit.esc(name);
			photo.setAttribute('data-state', 'open');
		}, App.reduceMotion.matches ? 0 : App.token('--dur_fast'));
	});

	/* 현황 */
	q('[data-stat-list]').innerHTML = MOCK.stats.map(UI.statItem).join('');
	App.qa('[data-fill]').forEach(function (b) { b.style.setProperty('--fill', Math.min(1, b.getAttribute('data-fill') / 20).toFixed(3)); });

	/* 교육 · 행사 : 올리거나 포커스한 줄을 오른쪽에 미리보기 */
	var eduList = q('[data-edu-list]'), view = q('[data-edu-view]'), current = -1;
	eduList.innerHTML = MOCK.edu.map(UI.eduItem).join('');
	function preview(i) {
		if (i === current) return;
		current = i;
		qa('a', eduList).forEach(function (a) { a.classList.toggle('on', +a.getAttribute('data-edu') === i); });
		view.setAttribute('data-state', 'closed');
		setTimeout(function () {
			view.innerHTML = UI.eduView(MOCK.edu[i]);
			view.setAttribute('data-state', 'open');
		}, App.reduceMotion.matches ? 0 : App.token('--dur_fast'));
	}
	qa('a', eduList).forEach(function (a) {
		var i = +a.getAttribute('data-edu');
		a.addEventListener('mouseenter', function () { preview(i); });
		a.addEventListener('focus', function () { preview(i); });
	});
	preview(0);

	/* 입주기업 */
	q('[data-tenant-list]').innerHTML = MOCK.tenants.map(UI.tenantCard).join('');

	/* 알림마당 탭 */
	qa('[data-board]').forEach(function (ul) { ul.innerHTML = MOCK.board[ul.getAttribute('data-board')].map(UI.boardRow).join(''); });
	Kit.initTabs(q('[data-board-tabs]'));
});
