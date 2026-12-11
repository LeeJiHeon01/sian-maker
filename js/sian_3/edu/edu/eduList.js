/* 경영 교육 목록 : 분야 칩 · 검색 · 쪽 번호 (큰 날짜) */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	UI.boardPage({
		items: MOCK.eduList, chips: MOCK.eduCates, chipKey: 'cate', per: 6, keys: function () { return ['tit', 'teacher', 'target']; },
		row: function (c, q) {
			return '<li><a href="' + UI.url('eduDetail', { id: c.id }) + '"><span class="row_lead"><b>' + e(c.date) + '</b><span>' + e(c.dow) + '요일</span></span>' +
				'<span class="row_body"><span class="row_top"><span class="cate">' + e(c.cate) + '</span><span class="badge state ' + e(c.state) + '">' + UI.STATE_TXT[c.state] + '</span></span>' +
				'<strong data-vt="item_tit">' + UI.mark(c.tit, q) + '</strong><span class="row_meta"><span>' + ic('clock') + e(c.when.slice(c.when.indexOf(')') + 2)) + '</span><span>' + ic('map-pin') + e(c.place) + '</span><span>' + ic('user') + e(c.target) + '</span></span></span>' +
				'<span class="row_end"><b>' + e(c.seatTxt) + '</b>' + ic('arrow-right') + '</span></a></li>';
		},
		empty: '조건에 맞는 교육이 없습니다.'
	});
});
