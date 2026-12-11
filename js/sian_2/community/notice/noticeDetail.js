/* 공지 보기 : 본문 · 첨부 · 이전/다음 */
document.addEventListener('DOMContentLoaded', function () {
	UI.detailPage({
		items: MOCK.notices, detail: 'noticeDetail', list: 'noticeList',
		render: function (n) {
			return UI.viewHead(n.cate, n.pin ? '<span class="badge">고정</span>' : '', n.tit, [['작성', n.writer], ['등록일', n.date], ['조회', n.view.toLocaleString('ko-KR')]]) +
				'<div class="bbsView_body"><div class="bbsView_contents">' + UI.paras(n.body) + '</div></div>' + UI.viewFiles(n.files);
		}
	});
});
