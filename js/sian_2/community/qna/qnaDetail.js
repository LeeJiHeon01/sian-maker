/* 질문 보기 : 질문 · 답변(replyArea) · 비공개 처리 · 내 글 삭제(확인 창) */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc;
	var items = App.store.get('sian2_qna', []).concat(MOCK.qna);
	UI.detailPage({
		items: items, detail: 'qnaDetail', list: 'qnaList',
		render: function (n) {
			var locked = n.secret && !n.mine;
			var body = locked ? '<p>비공개 글입니다. 작성자만 볼 수 있습니다.</p>' : '<p>' + e(n.body) + '</p>';
			var reply = locked ? '' : (n.done
				? '<section class="replyArea" aria-labelledby="reply_tit"><div class="reply_head"><span class="badge state ing">답변 완료</span><strong id="reply_tit">답변</strong></div><p>' + e(n.answer) + '</p></section>'
				: '<section class="replyArea" aria-labelledby="reply_tit"><div class="reply_head"><span class="badge state wait">답변 준비</span><strong id="reply_tit">답변</strong><span>평일 이틀 안에 답합니다.</span></div></section>');
			return UI.viewHead(n.cate, n.secret ? '<span class="badge">비공개</span>' : '', n.tit, [['작성자', n.writer], ['등록일', n.date], ['조회', n.view]]) +
				'<div class="bbsView_body"><div class="bbsView_contents">' + body + '</div>' + reply + '</div>';
		},
		buttons: function (n) { return n.mine ? '<button type="button" class="btn btn-line-danger" id="del_btn">삭제</button>' : ''; }
	});
	var del = document.getElementById('del_btn');
	if (del) del.addEventListener('click', function () {
		UI.confirm('이 질문을 지울까요? 지운 글은 되살릴 수 없습니다.', '삭제', true, '질문 삭제').then(function (ok) {
			if (!ok) return;
			var id = App.getParam('id');
			App.store.set('sian2_qna', App.store.get('sian2_qna', []).filter(function (x) { return x.id !== id; }));
			App.toast('질문을 지웠습니다.');
			setTimeout(function () { location.href = UI.url('qnaList'); }, 700);
		});
	});
});
