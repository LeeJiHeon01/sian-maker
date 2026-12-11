/* 시안 19 메인 : 이번 호 · 방문 목적 고르기 · 기술 분야 거르기 · 성과 · 공고 · 시설 · 담당자 · 공지 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	var q = App.q;
	q('[data-issue-list]').innerHTML = MOCK.issue.map(UI.issueItem).join('');

	var pickList = q('[data-pick-list]');
	function drawPick(key) { pickList.innerHTML = MOCK.audience[key].links.map(UI.pickLink).join(''); Kit.stagger(pickList); }
	UI.bindPick(q('[data-pick]'), function (b) { drawPick(b.getAttribute('data-key')); });
	drawPick('biz');

	var techList = q('[data-tech-list]');
	function drawTech(field) {
		techList.innerHTML = MOCK.techs.filter(function (t) { return field === 'all' || t.field === field; }).map(UI.techRow).join('');
		Kit.stagger(techList);
	}
	UI.bindPick(q('[data-tech-filter]'), function (b) { drawTech(b.getAttribute('data-field')); });
	drawTech('all');

	q('[data-story-list]').innerHTML = UI.storyView(MOCK.stories);
	q('[data-call-list]').innerHTML = MOCK.calls.map(UI.callRow).join('');
	q('[data-fac-list]').innerHTML = MOCK.facilities.map(UI.facRow).join('');
	q('[data-contact-list]').innerHTML = MOCK.contacts.map(UI.contactRow).join('');
	q('[data-notice]').innerHTML = UI.noticeView(MOCK.notices);
});
