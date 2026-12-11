/* 지원사업 상세 : 지원 내용 · 대상 · 기간 · 제출 서류 · 절차 · 신청 버튼 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc;
	UI.detailPage({
		items: MOCK.biz, detail: 'bizDetail', list: 'bizList',
		render: function (b) {
			var rows = [['지원 내용', b.amount], ['대상', b.target], ['접수 기간', b.period], ['담당', b.org]];
			return UI.viewHead(b.field, '<span class="badge state ' + e(b.state) + '">' + UI.STATE_TXT[b.state] + ' · ' + e(b.dday) + '</span>', b.tit, [['공고일', '2026.11.17'], ['문의', '1577-0000']]) +
				'<div class="bbsView_body"><div class="bbsView_contents"><p>' + e(b.exp) + '</p></div></div>' +
				'<div class="dl_tb_group">' + rows.map(function (r) { return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + e(r[0]) + '</dt><dd>' + e(r[1]) + '</dd></dl></div>'; }).join('') + '</div>' +
				'<section class="sub_sec"><h3 class="sm_tit">선정 절차</h3><ol class="flow_list">' + b.flow.map(function (f) { return '<li><strong>' + e(f) + '</strong></li>'; }).join('') + '</ol></section>' +
				'<section class="sub_sec"><h3 class="sm_tit">제출 서류</h3><ul class="list_st_dot">' + b.docs.map(function (d) { return '<li>' + e(d) + '</li>'; }).join('') + '</ul></section>' +
				UI.viewFiles([['공고문.pdf', '612KB'], ['신청서.hwp', '64KB']]);
		},
		buttons: function (b) {
			return b.state === 'end' ? '<button type="button" class="btn btn-primary" disabled><span>접수 마감</span></button>'
				: '<a href="' + UI.url('bizForm', { id: b.id }) + '" class="btn btn-primary"><span>신청하기</span>' + UI.arw() + '</a>';
		}
	});
});
