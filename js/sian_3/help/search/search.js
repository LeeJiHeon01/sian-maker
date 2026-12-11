/* 통합검색 : ?q= · 많이 찾는 말 · 게시판별 묶음 결과 · 찾은 말 표시 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon;
	var form = document.getElementById('search_form'), box = document.getElementById('search_result'), sumEl = document.getElementById('search_sum');
	var pop = document.getElementById('popular');
	pop.innerHTML = '<span class="total">많이 찾는 말</span>' + MOCK.popular.map(function (w) { return '<button type="button" class="cate_chip" data-word="' + e(w) + '">' + e(w) + '</button>'; }).join('');
	var GROUPS = [
		{ name: '지원사업', list: 'bizList', items: MOCK.biz, keys: ['tit', 'target', 'field'], link: function (x) { return UI.url('bizDetail', { id: x.id }); }, meta: function (x) { return x.field + ' · ' + x.amount; } },
		{ name: '교육', list: 'eduList', items: MOCK.eduList, keys: ['tit', 'cate', 'target'], link: function (x) { return UI.url('eduDetail', { id: x.id }); }, meta: function (x) { return x.when; } },
		{ name: '공지사항', list: 'noticeList', items: MOCK.notices, keys: ['tit', 'body'], link: function (x) { return UI.url('noticeDetail', { id: x.id }); }, meta: function (x) { return x.date + ' · ' + x.writer; } },
		{ name: '학습 자료', list: 'archiveList', items: MOCK.resources, keys: ['tit', 'body'], link: function (x) { return UI.url('archiveDetail', { id: x.id }); }, meta: function (x) { return x.type + ' · ' + x.date; } },
		{ name: '자주 묻는 질문', list: 'faq', items: MOCK.faq.map(function (f) { return { tit: f.q, body: f.a }; }), keys: ['tit', 'body'], link: function () { return UI.url('faq'); }, meta: function (x) { return x.body; } }
	];
	function hit(x, keys, q) { return keys.some(function (k) { var v = x[k]; return String(Array.isArray(v) ? v.join(' ') : v || '').toLowerCase().indexOf(q) > -1; }); }
	function run(q) {
		var s = new URLSearchParams(); if (q) s.set('q', q);
		history.replaceState(null, '', location.pathname + (q ? '?' + s : ''));
		form.q.value = q;
		if (!q) { sumEl.textContent = '찾을 말을 입력하거나 많이 찾는 말을 눌러 보세요.'; box.innerHTML = ''; return; }
		var lq = q.toLowerCase(), total = 0;
		var html = GROUPS.map(function (g, gi) {
			var found = g.items.filter(function (x) { return hit(x, g.keys, lq); });
			total += found.length;
			if (!found.length) return '';
			return '<section class="sub_sec" aria-labelledby="sg_' + gi + '"><div class="bbs_top"><h2 class="sm_tit" id="sg_' + gi + '">' + g.name + ' <span class="total"><strong>' + found.length + '</strong>건</span></h2>' +
				'<a href="' + UI.url(g.list, { q: q }) + '" class="link_more">' + g.name + ' 더보기' + ic('arrow-right') + '</a></div><ul class="bbs_type_list">' +
				found.slice(0, 3).map(function (x) {
					return '<li><a href="' + g.link(x) + '"><span class="row_body"><strong>' + UI.mark(x.tit, q) + '</strong><p class="ellip">' + UI.mark(g.meta(x), q) + '</p></span><span class="row_end">' + ic('arrow-right') + '</span></a></li>';
				}).join('') + '</ul></section>';
		}).join('');
		sumEl.innerHTML = '「' + e(q) + '」 검색 결과 <strong>' + total + '</strong>건';
		box.innerHTML = total ? html : Kit.stateMessage(false, '「' + q + '」에 맞는 결과가 없습니다. 띄어쓰기를 바꾸거나 더 짧은 말로 찾아보세요.');
	}
	UI.bindSearch(form, run);
	pop.addEventListener('click', function (ev) { var b = ev.target.closest('[data-word]'); if (b) run(b.getAttribute('data-word')); });
	run(App.getParam('q') || '');
});
