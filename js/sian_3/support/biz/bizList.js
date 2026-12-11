/* 지원사업 공고 목록 : 분야 칩 · 검색 · 접수 상태 · 쪽 번호 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon, sel = document.getElementById('state_sel');
	var p = UI.boardPage({
		items: MOCK.biz, chips: MOCK.bizFields, chipKey: 'field', per: 6, keys: function () { return ['tit', 'target', 'amount']; },
		extra: function (b) { return !sel.value || (sel.value === 'open' ? b.state !== 'end' : b.state === 'end'); },
		row: function (b, q) {
			return '<li><a href="' + UI.url('bizDetail', { id: b.id }) + '"><span class="row_lead"><b>' + e(b.dday) + '</b><span>' + e(b.end) + (b.end === '상시' ? '' : ' 마감') + '</span></span>' +
				'<span class="row_body"><span class="row_top"><span class="badge">' + e(b.field) + '</span><span class="badge state ' + e(b.state) + '">' + UI.STATE_TXT[b.state] + '</span></span>' +
				'<strong data-vt="item_tit">' + UI.mark(b.tit, q) + '</strong><span class="row_meta"><span>' + ic('coins') + e(b.amount) + '</span><span>' + ic('user') + UI.mark(b.target, q) + '</span></span></span>' +
				'<span class="row_end">' + ic('arrow-right') + '</span></a></li>';
		},
		empty: '조건에 맞는 공고가 없습니다.'
	});
	sel.addEventListener('change', p.apply);
});
