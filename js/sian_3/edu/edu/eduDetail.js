/* 교육 상세 : 때 · 장소 · 강사 · 순서 · 신청 버튼 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc;
	UI.detailPage({
		items: MOCK.eduList, detail: 'eduDetail', list: 'eduList',
		render: function (c) {
			var rows = [['때', c.when], ['장소', c.place], ['강사', c.teacher], ['정원', c.cap + '명 (' + c.seatTxt + ')'], ['대상', c.target], ['수강료', '무료']];
			return UI.viewHead(c.cate, '<span class="badge state ' + e(c.state) + '">' + UI.STATE_TXT[c.state] + '</span>', c.tit, [['신청', '선착순'], ['문의', '1577-0000']]) +
				'<div class="bbsView_body"><div class="bbsView_contents"><p>' + e(c.exp) + '</p></div></div>' +
				'<div class="dl_tb_group">' + rows.map(function (r) { return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + e(r[0]) + '</dt><dd>' + e(r[1]) + '</dd></dl></div>'; }).join('') + '</div>' +
				'<section class="sub_sec"><h3 class="sm_tit">순서</h3><ol class="flow_list">' + c.plan.map(function (p) { return '<li><strong>' + e(p) + '</strong></li>'; }).join('') + '</ol></section>';
		},
		buttons: function (c) {
			return c.state === 'end' ? '<button type="button" class="btn btn-primary" disabled><span>마감된 교육</span></button>'
				: '<a href="' + UI.url('eduForm', { id: c.id }) + '" class="btn btn-primary"><span>' + (c.state === 'wait' ? '대기 신청' : '교육 신청') + '</span>' + UI.arw() + '</a>';
		}
	});
});
