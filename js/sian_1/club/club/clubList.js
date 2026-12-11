/* 동아리 찾기 : 분야 칩 · 검색 · 모집 중만 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon, only = document.getElementById('recruit_only');
	var p = UI.boardPage({
		items: MOCK.clubs, chips: MOCK.clubCates, chipKey: 'cate', per: 6, keys: function () { return ['tit', 'exp']; },
		extra: function (c) { return !only.checked || c.recruit; },
		row: function (c, q) {
			return '<li><a href="' + UI.url('clubDetail', { id: c.id }) + '"><span class="row_lead"><b>' + c.members + '명</b><span>회원</span></span>' +
				'<span class="row_body"><span class="row_top"><span class="cate">' + e(c.cate) + '</span>' +
				(c.recruit ? '<span class="badge state ing">회원 모집 중</span>' : '<span class="badge state end">모집 안 함</span>') + '</span>' +
				'<strong data-vt="item_tit">' + UI.mark(c.tit, q) + '</strong><p>' + UI.mark(c.exp, q) + '</p>' +
				'<span class="row_meta"><span>' + ic('clock') + e(c.meet) + '</span><span>' + ic('map-pin') + e(c.place) + '</span></span></span>' +
				'<span class="row_end">' + ic('arrow-right') + '</span></a></li>';
		},
		empty: '조건에 맞는 동아리가 없습니다.'
	});
	only.addEventListener('change', p.apply);
});
