/* 로그인 : 아이디 저장 · Caps Lock · 비밀번호 보기 → 가상 회원으로 통과 */
document.addEventListener('DOMContentLoaded', function () {
	var form = document.getElementById('login_form'), save = document.getElementById('lg_save');
	var kept = App.store.get('sian2_saved_id', '');
	if (kept) { form.id.value = kept; save.checked = true; }
	UI.initPw(form);
	UI.liveCheck(form);
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(form)) return;
		App.store.set('sian2_saved_id', save.checked ? form.id.value.trim() : '');
		UI.login(form.id.value.trim());
		var next = App.store.get('sian2_after_login', '');
		App.store.set('sian2_after_login', '');
		App.toast(MOCK.user.name + ' 님, 어서 오세요.');
		setTimeout(function () { location.href = next || UI.url('myCourse'); }, 500);
	});
});
