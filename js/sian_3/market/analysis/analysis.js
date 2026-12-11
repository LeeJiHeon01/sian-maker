/* 상권 분석 : 골목 탭(?tab=) → 지표 카드 · 업종 순위 · 막대 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, tabs = document.getElementById('alley_tabs'), panels = document.getElementById('alley_panels');
	var maxP = Math.max.apply(null, MOCK.market.map(function (m) { return m.people; }));
	tabs.innerHTML = MOCK.market.map(function (m, i) { return '<button type="button" role="tab" id="mt_' + i + '" aria-controls="mp_' + i + '" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-tab="' + i + '">' + e(m.alley) + '</button>'; }).join('');
	panels.innerHTML = MOCK.market.map(function (m, i) {
		return '<div role="tabpanel" id="mp_' + i + '" aria-labelledby="mt_' + i + '" tabindex="0"' + (i ? ' hidden' : '') + '>' +
			'<dl class="stat_list"><div><dt>가게</dt><dd>' + m.shops + '<small>곳</small></dd></div><div><dt>하루 오가는 사람</dt><dd>' + m.people.toLocaleString('ko-KR') + '<small>명</small></dd></div>' +
			'<div><dt>가게당 월 매출 (중간값)</dt><dd>' + m.sales.toLocaleString('ko-KR') + '<small>만 원</small></dd></div><div><dt>빈 점포</dt><dd>' + m.empty + '<small>%</small></dd></div><div><dt>지난해보다 매출</dt><dd>' + e(m.grow) + '</dd></div></dl>' +
			'<div class="twin_con sub_sec"><section><h2 class="sm_tit">많은 업종</h2><ol class="list_st_dot">' + m.top.map(function (t) { return '<li>' + e(t) + '곳</li>'; }).join('') + '</ol></section>' +
			'<section><h2 class="sm_tit">골목별 오가는 사람</h2><ul class="bar_list">' + MOCK.market.map(function (x) { return '<li' + (x === m ? ' class="on"' : '') + '><span>' + e(x.alley) + '</span><span class="bar"><span style-fill="' + Math.round(x.people / maxP * 100) + '"></span></span><b>' + x.people.toLocaleString('ko-KR') + '</b></li>'; }).join('') + '</ul></section></div></div>';
	}).join('');
	App.qa('[style-fill]', panels).forEach(function (b) { b.parentElement.style.setProperty('--fill', Number(b.getAttribute('style-fill')) / 100); b.removeAttribute('style-fill'); });
	var t = Kit.initTabs(tabs, function (tab) { var s = new URLSearchParams(location.search); s.set('tab', tab.getAttribute('data-tab')); history.replaceState(null, '', location.pathname + '?' + s); });
	var want = App.getParam('tab'), tab = want && tabs.querySelector('[data-tab="' + want + '"]');
	if (tab) t.select(tab);
});
