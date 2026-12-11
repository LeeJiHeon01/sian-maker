/* 동아리 소개 : ?id= 소개 · 모임 정보 · 가입 문의 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc;
	UI.detailPage({
		items: MOCK.clubs, detail: 'clubDetail', list: 'clubList',
		render: function (c) {
			return UI.viewHead(c.cate, c.recruit ? '<span class="badge state ing">회원 모집 중</span>' : '<span class="badge state end">모집 안 함</span>', c.tit, [['대표', c.leader], ['등록', c.since + '년'], ['회원', c.members + '명']]) +
				'<div class="view_photo"><img src="' + UI.img(MOCK.photo[c.id]) + '" alt="" data-vt-target="item_img"></div>' +
				'<div class="bbsView_body"><div class="bbsView_contents"><p>' + e(c.exp) + '</p></div></div>' +
				'<div class="dl_tb_group"><div class="dl_tb_row"><dl class="dl_tb dl_tb_twin"><dt>모임 때</dt><dd>' + e(c.meet) + '</dd></dl><dl class="dl_tb dl_tb_twin"><dt>모임 곳</dt><dd>' + e(c.place) + '</dd></dl></div>' +
				'<div class="dl_tb_row"><dl class="dl_tb"><dt>가입 방법</dt><dd>' + (c.recruit ? '묻고 답하기에 분류 「동아리」로 남기면 평생학습팀이 대표에게 전해 드립니다.' : '지금은 회원을 받지 않습니다.') + '</dd></dl></div></div>';
		},
		buttons: function (c) { return c.recruit ? '<a href="' + UI.url('qnaForm') + '" class="btn btn-primary">가입 문의 남기기</a>' : ''; }
	});
});
