/* 회원가입 : 약관 → 정보(아이디 중복 확인 · 비밀번호 세기 · 검사) → 완료 */
document.addEventListener('DOMContentLoaded', function () {
	var form = document.getElementById('join_form'), wrap = document.querySelector('.member_box');
	var idIn = document.getElementById('jn_id'), chk = document.getElementById('id_chk'), ok = document.getElementById('id_ok');
	var pwIn = document.getElementById('jn_pw'), meter = document.getElementById('pw_meter'), lvl = document.getElementById('pw_level');
	var TAKEN = ['admin', 'learner01', 'garam', 'test1'];
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.initPw(form);
	UI.liveCheck(form);
	var before = {};
	form.addEventListener('click', function (ev) {
		var n = ev.target.closest('[data-next]'), p = ev.target.closest('[data-prev]');
		if (n && UI.checkForm(form, n.closest('.step_panel'))) UI.goStep(wrap, Number(n.getAttribute('data-next')));
		if (p) UI.goStep(wrap, Number(p.getAttribute('data-prev')));
	});
	idIn.addEventListener('input', function () { chk.removeAttribute('data-ok'); if (!ok.hidden) App.hide(ok); });
	chk.addEventListener('click', function () {
		var v = idIn.value.trim();
		if (!/^[a-z][a-z0-9]{4,11}$/.test(v)) { UI.setError(idIn, '영문 소문자로 시작하는 5~12자(영문 소문자 · 숫자)로 입력해 주세요.'); idIn.focus(); return; }
		if (TAKEN.indexOf(v) > -1) { UI.setError(idIn, '이미 쓰고 있는 아이디입니다. 다른 아이디를 입력해 주세요.'); idIn.focus(); return; }
		UI.setError(idIn, '');
		chk.setAttribute('data-ok', 'true');
		App.show(ok);
	});
	var WORD = ['', '약함', '보통', '안전', '매우 안전'];
	pwIn.addEventListener('input', function () {
		var n = UI.pwLevel(pwIn.value);
		meter.setAttribute('data-level', n);
		lvl.textContent = n ? '비밀번호 세기: ' + WORD[n] : '영문 · 숫자 · 특수문자를 섞어 8~16자';
	});
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(form, document.getElementById('step_2'))) return;
		document.getElementById('join_name').textContent = form.name.value.trim();
		UI.goStep(wrap, 3);
	});
});
