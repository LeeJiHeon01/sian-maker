/* 시안 18 컴포넌트 모음 : 탭 · 폼 검사 시험 */
document.addEventListener('DOMContentLoaded', function () {
	'use strict';
	Kit.initTabs(document.querySelector('[data-ui-tabs]'));
	var form = document.getElementById('ui_form_box');
	UI.liveCheck(form);
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (UI.checkForm(form)) App.toast('입력한 내용이 맞습니다.');
	});
});
