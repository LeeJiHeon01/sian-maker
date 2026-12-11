/* 시설 안내 : 층 탭, 고른 층은 ?tab= 으로 기억 */
document.addEventListener('DOMContentLoaded', function () {
	var list = document.getElementById('floor_tab');
	var t = Kit.initTabs(list, function (tab) {
		var s = new URLSearchParams(location.search);
		s.set('tab', tab.getAttribute('data-tab'));
		history.replaceState(null, '', location.pathname + '?' + s);
	});
	var want = App.getParam('tab');
	var tab = want && list.querySelector('[data-tab="' + want + '"]');
	if (tab) t.select(tab);
});
