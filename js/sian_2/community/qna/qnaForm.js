/* 질문 남기기 : 로그인 확인 · 검사 · 글자 수 · 첨부(10MB) → App.store 에 저장하고 질문 보기로 */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var form = document.getElementById('qna_form'), len = document.getElementById('qa_len');
	UI.initFiles(form);
	UI.liveCheck(form);
	form.body.addEventListener('input', function () { len.textContent = form.body.value.length.toLocaleString('ko-KR'); });
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(form)) return;
		var id = 'q' + Date.now();
		var name = MOCK.user.name;
		var list = App.store.get('sian2_qna', []);
		list.unshift({ id: id, mine: true, cate: form.cate.value, tit: form.tit.value.trim(), body: form.body.value.trim(), secret: form.querySelector('[name="secret"]:checked').value === 'y', writer: name.charAt(0) + '○○', date: '2026.12.10', view: 0, done: false });
		App.store.set('sian2_qna', list);
		App.toast('질문을 남겼습니다.');
		setTimeout(function () { location.href = UI.url('qnaDetail', { id: id }); }, 500);
	});
});
