/* 연혁 : 연대 탭, 고른 탭은 ?tab= 으로 기억 */
document.addEventListener('DOMContentLoaded', function () {
	var list = document.getElementById('history_tab');
	var t = Kit.initTabs(list, function (tab) {
		var s = new URLSearchParams(location.search);
		s.set('tab', tab.getAttribute('data-tab'));
		history.replaceState(null, '', location.pathname + '?' + s);
	});
	var want = App.getParam('tab');
	var tab = want && list.querySelector('[data-tab="' + want + '"]');
	if (tab) t.select(tab);
});
