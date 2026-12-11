/* 자료 보기 : 설명 · 첨부 여러 개 */
document.addEventListener('DOMContentLoaded', function () {
	UI.detailPage({
		items: MOCK.resources, detail: 'archiveDetail', list: 'archiveList',
		render: function (r) {
			return UI.viewHead(r.type, '', r.tit, [['작성', r.writer], ['등록일', r.date], ['내려받음', r.view]]) +
				'<div class="bbsView_body"><div class="bbsView_contents">' + UI.paras(r.body) + '</div></div>' + UI.viewFiles(r.files);
		}
	});
});
