/* 회원정보 수정 : 비밀번호 다시 확인 → 정보 수정 · 저장 → 탈퇴(확인 창) */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var u = MOCK.user, saved = App.store.get('sian3_profile', {}), wrap = document.querySelector('.sub_con .inner');
	var pw = document.getElementById('pw_form'), info = document.getElementById('info_form');
	UI.initPw(wrap);
	UI.liveCheck(info);
	document.getElementById('mi_id').textContent = u.id;
	document.getElementById('mi_join').textContent = u.joined;
	document.getElementById('mi_name').value = u.name;
	document.getElementById('mi_phone').value = saved.phone || u.phone;
	document.getElementById('mi_email').value = saved.email || u.email;
	pw.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(pw)) return;
		UI.goStep(wrap, 2);
	});
	info.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(info)) return;
		App.store.set('sian3_profile', { phone: info.phone.value, email: info.email.value });
		App.toast('회원 정보를 저장했습니다.');
	});
	document.getElementById('leave_btn').addEventListener('click', function () {
		UI.confirm('탈퇴하면 수강 · 대관 내역을 다시 볼 수 없습니다. 정말 탈퇴할까요?', '탈퇴하기', true, '회원 탈퇴').then(function (ok) {
			if (!ok) return;
			UI.logout();
			App.toast('탈퇴했습니다. 그동안 이용해 주셔서 고맙습니다.');
			setTimeout(function () { location.href = UI.url('main'); }, 900);
		});
	});
});
