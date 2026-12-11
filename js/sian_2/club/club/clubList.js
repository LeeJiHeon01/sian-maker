/* 동아리 찾기 : 분야 칩 · 검색 · 모집 중만 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon, only = document.getElementById('recruit_only');
	var p = UI.boardPage({
		items: MOCK.clubs, chips: MOCK.clubCates, chipKey: 'cate', per: 6, keys: function () { return ['tit', 'exp']; },
		extra: function (c) { return !only.checked || c.recruit; },
		row: function (c, q) {
			return '<li><a href="' + UI.url('clubDetail', { id: c.id }) + '" class="photo_card"><div class="card_img">' +
				(c.recruit ? '<span class="badge on_photo state ing">회원 모집 중</span>' : '<span class="badge on_photo state end">모집 안 함</span>') +
				'<img src="' + UI.img(MOCK.photo[c.id]) + '" alt="" loading="lazy" data-vt="item_img"></div>' +
				'<div class="card_body"><span class="cate">' + e(c.cate) + ' · 회원 ' + c.members + '명</span><strong data-vt="item_tit">' + UI.mark(c.tit, q) + '</strong>' +
				'<dl class="card_info"><div><dt>모임</dt><dd>' + e(c.meet) + '</dd></div><div><dt>장소</dt><dd>' + e(c.place) + '</dd></div></dl></div></a></li>';
		},
		empty: '조건에 맞는 동아리가 없습니다.'
	});
	only.addEventListener('change', p.apply);
});
