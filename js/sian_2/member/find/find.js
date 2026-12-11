/* 아이디 · 비밀번호 찾기 : 탭(?tab=) · 검사 · 결과 */
document.addEventListener('DOMContentLoaded', function () {
	var list = document.getElementById('find_tab');
	var t = Kit.initTabs(list, function (tab) {
		var s = new URLSearchParams(location.search);
		s.set('tab', tab.getAttribute('data-tab'));
		history.replaceState(null, '', location.pathname + '?' + s);
	});
	var want = App.getParam('tab');
	var tab = want && list.querySelector('[data-tab="' + want + '"]');
	if (tab) t.select(tab);
	[['find_id_form', 'id_result'], ['find_pw_form', 'pw_result']].forEach(function (p) {
		var f = document.getElementById(p[0]), r = document.getElementById(p[1]);
		UI.liveCheck(f);
		f.addEventListener('submit', function (ev) {
			ev.preventDefault();
			if (!UI.checkForm(f)) return;
			App.hide(f).then(function () { App.show(r); r.querySelector('a').focus(); });
		});
	});
});
