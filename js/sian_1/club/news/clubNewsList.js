/* 활동 소식 목록 : 검색 · 쪽 번호 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	UI.boardPage({
		items: MOCK.clubNews, per: 5, keys: function () { return ['tit', 'club']; },
		row: function (n, q) {
			return '<li><a href="' + UI.url('clubNewsDetail', { id: n.id }) + '"><span class="row_lead"><b>' + e(n.date.slice(5)) + '</b><span>' + e(n.date.slice(0, 4)) + '</span></span>' +
				'<span class="row_body"><span class="row_top"><span class="cate">' + UI.mark(n.club, q) + '</span></span><strong data-vt="item_tit">' + UI.mark(n.tit, q) + '</strong><p class="ellip">' + e(n.body[0]) + '</p></span>' +
				'<span class="row_end">' + ic('arrow-right') + '</span></a></li>';
		}
	});
});
