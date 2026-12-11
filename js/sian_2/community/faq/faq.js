/* 자주 묻는 질문 : 분류 칩 · 검색 · 아코디언 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	var NAME = {};
	MOCK.faqCates.forEach(function (c) { NAME[c[0]] = c[1]; });
	UI.boardPage({
		items: MOCK.faq, chips: MOCK.faqCates, chipKey: 'cate', per: 20, keys: function () { return ['q', 'a']; },
		row: function (f, q) {
			var i = MOCK.faq.indexOf(f);
			return '<li><button type="button" class="faq_q" aria-expanded="false" aria-controls="faq_a_' + i + '"><b aria-hidden="true">Q</b><span>' + UI.mark(f.q, q) + '</span><small>' + e(NAME[f.cate]) + '</small>' + ic('chevron-down') + '</button>' +
				'<div class="faq_a" id="faq_a_' + i + '" hidden><div><b aria-hidden="true">A</b><p>' + UI.mark(f.a, q) + '</p></div></div></li>';
		},
		empty: '찾는 질문이 없습니다. 묻고 답하기에 남겨 주세요.'
	});
	UI.initAcc(document.getElementById('list'));
});
