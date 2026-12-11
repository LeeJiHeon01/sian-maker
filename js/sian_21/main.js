/* 시안 21 메인 : 소화기 수량 계산 · 사실 칸 · 제품 탭 · 인증 표 · 교체 주기 · 사례 · 자료 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	var q = App.q, qa = App.qa;
	var form = q('#calc_form'), result = q('[data-calc-result]'), area = q('#calc_area');
	q('[data-calc-uses]').innerHTML = Object.keys(MOCK.uses).map(UI.useRadio).join('');
	function calc() {
		var use = form.querySelector('[name="use"]:checked').value;
		result.innerHTML = UI.calcResult(use, +area.value);
	}
	form.addEventListener('change', calc);
	area.addEventListener('input', calc);
	form.addEventListener('submit', function (ev) { ev.preventDefault(); calc(); });
	calc();

	q('[data-fact-list]').innerHTML = MOCK.facts.map(UI.factItem).join('');
	qa('[data-prod]').forEach(function (p) { p.innerHTML = UI.prodPanel(MOCK.products[p.getAttribute('data-prod')]); });
	Kit.initTabs(q('[data-prod-tabs]'));
	q('[data-cert-list]').innerHTML = MOCK.certs.map(UI.certRow).join('');
	q('[data-cycle-list]').innerHTML = MOCK.cycle.map(UI.cycleItem).join('');
	q('[data-case]').innerHTML = UI.caseView(MOCK.cases);
	q('[data-file-list]').innerHTML = MOCK.files.map(UI.fileBtn).join('');
});
