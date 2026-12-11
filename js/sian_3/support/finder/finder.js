/* 맞춤 지원 찾기 : 업력 · 고민 고르기 → 맞는 지원사업 · 자금 · 교육 */
document.addEventListener('DOMContentLoaded', function () {
	var e = Kit.esc, ic = Kit.icon, form = document.getElementById('finder_form'), box = document.getElementById('finder_result');
	var MAP = {
		start: { biz: ['b39'], fund: 'f1', edu: ['e4'] }, sales: { biz: ['b41', 'b40'], fund: 'f2', edu: ['e1', 'e4'] },
		store: { biz: ['b41'], fund: 'f3', edu: ['e3'] }, close: { biz: ['b38'], fund: 'f4', edu: ['e5'] }, online: { biz: ['b40', 'b36'], fund: 'f2', edu: ['e1'] }
	};
	function find(list, id) { return list.filter(function (x) { return x.id === id; })[0]; }
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		if (!UI.checkForm(form)) return;
		var k = form.querySelector('[name="need"]:checked').value, m = MAP[k], f = find(MOCK.funds, m.fund);
		var biz = m.biz.map(function (id) { var b = find(MOCK.biz, id); return '<li><a href="' + UI.url('bizDetail', { id: b.id }) + '"><span class="row_body"><span class="row_top"><span class="badge">' + e(b.field) + '</span><span class="badge state ' + b.state + '">' + e(b.dday) + '</span></span><strong>' + e(b.tit) + '</strong><span class="row_meta"><span>' + e(b.amount) + '</span></span></span><span class="row_end">' + ic('arrow-right') + '</span></a></li>'; }).join('');
		var edu = m.edu.map(function (id) { var c = find(MOCK.eduList, id); return '<li><a href="' + UI.url('eduDetail', { id: c.id }) + '"><span class="row_body"><strong>' + e(c.tit) + '</strong><span class="row_meta"><span>' + e(c.when) + '</span></span></span><span class="row_end">' + ic('arrow-right') + '</span></a></li>'; }).join('');
		box.innerHTML = '<h2 class="step_tit" tabindex="-1">맞는 지원 ' + (m.biz.length + m.edu.length + 1) + '가지</h2>' +
			'<section class="sub_sec"><h3 class="sm_tit">지원사업</h3><ul class="bbs_type_list">' + biz + '</ul></section>' +
			'<section class="sub_sec"><h3 class="sm_tit">정책자금</h3><div class="exp_wrap"><p class="exp_txt mark">' + e(f.name) + ' — ' + e(f.limit) + ', ' + e(f.rate) + '</p><p class="exp_txt">' + e(f.exp) + '</p></div></section>' +
			'<section class="sub_sec"><h3 class="sm_tit">교육 · 상담</h3><ul class="bbs_type_list">' + edu + '</ul></section>';
		App.show(box).then(function () { box.querySelector('h2').focus(); });
		box.scrollIntoView({ block: 'start' });
	});
});
