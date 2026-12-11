/* 묻고 답하기 목록 : 분류 칩 · 검색 · 답변 상태 · 비공개 표시 · 질문 남기기(로그인) */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	var items = App.store.get('sian3_qna', []).concat(MOCK.qna);
	items.forEach(function (n, i) { n.no = items.length - i; });
	UI.boardPage({
		items: items, chips: MOCK.qnaCates, chipKey: 'cate', per: 8,
		row: function (n, q) {
			return '<tr><td class="m_hide">' + n.no + '</td><td class="pc_col">' + e(n.cate) + '</td>' +
				'<td class="tit"><a href="' + UI.url('qnaDetail', { id: n.id }) + '">' + (n.secret ? ic('lock') + '<span class="sr_only">비공개</span>' : '') + '<span data-vt="item_tit">' + UI.mark(n.tit, q) + '</span></a></td>' +
				'<td class="pc_col">' + e(n.writer) + '</td><td>' + e(n.date) + '</td>' +
				'<td>' + (n.done ? '<span class="badge state ing">답변 완료</span>' : '<span class="badge state wait">답변 준비</span>') + '</td></tr>';
		}
	});
	document.getElementById('write_btn').addEventListener('click', function (ev) {
		if (!UI.user()) { ev.preventDefault(); App.store.set('sian3_after_login', UI.url('qnaForm')); App.toast('질문은 로그인한 뒤 남길 수 있습니다.'); setTimeout(function () { location.href = UI.url('login'); }, 700); }
	});
});
