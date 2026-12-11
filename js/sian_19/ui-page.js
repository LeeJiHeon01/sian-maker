/* 시안 19 컴포넌트 모음 : 고르기 · 폼 검사 시험 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	UI.bindPick(document.querySelector('[data-ui-pick]'), function () {});
	var form = document.getElementById('ui_form_box');
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (UI.checkForm(form)) App.toast('입력한 내용이 맞습니다.');
	});
});
