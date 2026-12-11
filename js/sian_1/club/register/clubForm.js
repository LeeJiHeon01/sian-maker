/* 동아리 등록 : 검사 · 파일(10MB) · 동의 → 완료 */
document.addEventListener('DOMContentLoaded', function () {
	var form = document.getElementById('club_form');
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.initFiles(form);
	UI.liveCheck(form);
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(form)) return;
		document.getElementById('done_no').textContent = 'CL-2612-0' + (10 + Math.floor(Math.random() * 80));
		App.hide(form).then(function () {
			var d = document.getElementById('step_done');
			App.show(d);
			d.querySelector('h2').setAttribute('tabindex', '-1');
			d.querySelector('h2').focus();
		});
	});
});
