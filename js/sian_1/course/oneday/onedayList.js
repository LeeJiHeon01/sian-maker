/* 원데이 특강 목록 (가까운 날짜 순) : 분야 칩 · 검색 · 상태 거르기 · 쪽 번호 */
document.addEventListener('DOMContentLoaded', function () {
	var sel = document.getElementById('state_sel');
	var field = document.getElementById('search_field');
	var items = MOCK.courses.filter(function (c) { return c.type === 'oneday'; }).sort(function (a, b) { return (a.state === 'end') - (b.state === 'end') || a.date.localeCompare(b.date); });
	var p = UI.boardPage({
		items: items, chips: MOCK.courseCates, chipKey: 'cate', per: 6,
		keys: function () { return field ? [field.value] : ['tit', 'teacher']; },
		extra: function (c) { return !sel || !sel.value || (sel.value === 'open' ? c.state !== 'end' : c.state === 'end'); },
		row: function (c, q) { return UI.courseRow(q)(c); },
		empty: '조건에 맞는 강좌가 없습니다. 분야나 검색어를 바꿔 보세요.'
	});
	if (sel) sel.addEventListener('change', p.apply);
});
