/* 학습 자료실 목록 : 파일 형식 칩 · 검색 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	UI.boardPage({
		items: MOCK.resources, chips: MOCK.archiveCates, chipKey: 'type', per: 6,
		row: function (r, q) {
			return '<li><a href="' + UI.url('archiveDetail', { id: r.id }) + '"><span class="row_body"><span class="row_top"><span class="file_type">' + e(r.type) + '</span></span>' +
				'<strong data-vt="item_tit">' + UI.mark(r.tit, q) + '</strong><span class="row_meta"><span>' + e(r.date) + '</span><span>' + e(r.writer) + '</span><span>' + ic('paperclip') + '파일 ' + r.files.length + '개</span><span>' + ic('download') + '내려받음 ' + r.view + '</span></span></span>' +
				'<span class="row_end">' + ic('arrow-right') + '</span></a></li>';
		}
	});
});
