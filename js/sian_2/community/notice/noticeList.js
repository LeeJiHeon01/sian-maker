/* 공지사항 목록 : 고정 공지 맨 위 · 분류 칩 · 제목/내용 검색 · 쪽 번호 */
document.addEventListener('DOMContentLoaded', function () {
	var field = document.getElementById('search_field');
	UI.boardPage({
		items: MOCK.notices, chips: MOCK.noticeCates, chipKey: 'cate', per: 10,
		keys: function () { return [field.value]; },
		row: function (n, q) { return UI.boardRow('noticeDetail', q)(n); }
	});
});
