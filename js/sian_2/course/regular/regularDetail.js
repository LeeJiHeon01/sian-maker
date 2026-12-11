/* 강좌 상세 : ?id= 강좌 정보 · 수업 계획 · 이전/다음 · 신청 버튼 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc;
	var id = App.getParam('id');
	var cur = MOCK.courses.filter(function (x) { return x.id === id; })[0] || MOCK.courses[0];
	var LIST = { regular: 'regularList', oneday: 'onedayList', online: 'onlineList' };
	App.qa('.sub_tab_menu [data-menu]').forEach(function (a) {
		a.getAttribute('data-menu') === cur.type ? a.setAttribute('aria-current', 'page') : a.removeAttribute('aria-current');
	});
	function pairs(rows) {
		var h = '';
		for (var i = 0; i < rows.length; i += 2) {
			h += '<div class="dl_tb_row">' + rows.slice(i, i + 2).map(function (r) {
				return '<dl class="dl_tb dl_tb_twin"><dt>' + e(r[0]) + '</dt><dd>' + e(r[1]) + '</dd></dl>';
			}).join('') + '</div>';
		}
		return '<div class="dl_tb_group">' + h + '</div>';
	}
	UI.detailPage({
		items: MOCK.courses.filter(function (x) { return x.type === cur.type; }),
		detail: 'regularDetail', list: LIST[cur.type],
		render: function (c) {
			var badge = c.type === 'online' ? '<span class="badge">상시 수강</span>' : '<span class="badge state ' + e(c.state) + '">' + UI.STATE_TXT[c.state] + '</span>';
			var rows = [['기간', c.type === 'online' ? c.len + ' · 언제든' : (c.period || c.date + ' ' + c.dow)], ['시간', c.when], ['장소', c.place],
				['정원', c.cap ? c.cap + '명 (' + c.seatTxt + ')' : '제한 없음'], ['수강료', c.fee ? UI.won(c.fee) : '무료'], ['재료비 · 기타', c.extra || '없음']];
			var plan = '<div class="tb_wrap"><table class="tb_normal"><caption class="sr_only">회차별 수업 계획</caption><colgroup><col class="width15"><col></colgroup>' +
				'<thead><tr><th scope="col">회차</th><th scope="col">내용</th></tr></thead><tbody>' +
				c.plan.map(function (p, i) { return '<tr><th scope="row" class="tac">' + (i + 1) + '</th><td>' + e(p) + '</td></tr>'; }).join('') + '</tbody></table></div>';
			return UI.viewHead(c.cate, badge, c.tit, [['강사', c.teacher], ['대상', c.target]]) +
				'<div class="view_photo"><img src="' + UI.img(MOCK.photo[c.id]) + '" alt="" data-vt-target="item_img"></div>' +
				'<div class="bbsView_body"><div class="bbsView_contents"><p>' + e(c.exp) + '</p></div></div>' + pairs(rows) +
				'<section class="sub_sec"><h3 class="sm_tit">수업 계획</h3>' + plan + '</section>' +
				'<section class="sub_sec"><h3 class="sm_tit">알아 두세요</h3><ul class="list_st_dot"><li>결석이 세 번 넘으면 수료증을 드리지 않습니다.</li><li>강사 사정으로 쉬는 날은 학기 끝에 보강합니다.</li><li>환불 기준은 수강 신청 안내를 봐 주세요.</li></ul></section>';
		},
		buttons: function (c) {
			if (c.type === 'online') return '<button type="button" class="btn btn-primary" data-soon>바로 수강하기</button>';
			if (c.state === 'end') return '<button type="button" class="btn btn-primary" disabled>마감된 강좌</button>';
			return '<a href="' + UI.url('regularForm', { id: c.id }) + '" class="btn btn-primary">' + (c.state === 'wait' ? '대기 접수하기' : '수강 신청하기') + '</a>';
		}
	});
});
