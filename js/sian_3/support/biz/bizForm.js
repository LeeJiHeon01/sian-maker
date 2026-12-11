/* 지원사업 신청 : 로그인 확인 → 3단계(확인 · 동의 → 신청자 → 확인) → 완료(신청번호) → App.store 에 저장해 마이페이지 신청 내역으로 */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var id = App.getParam('id');
	var it = MOCK.biz.filter(function (x) { return x.id === id && x.state !== 'end'; })[0] || MOCK.biz.filter(function (x) { return x.state !== 'end'; })[0];
	var u = MOCK.user, form = document.getElementById('apply_form'), wrap = document.querySelector('.sub_con .inner');
	function sum(rows) {
		return rows.map(function (r) { return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + Kit.esc(r[0]) + '</dt><dd>' + Kit.esc(r[1] || '-') + '</dd></dl></div>'; }).join('');
	}
	var info = [['사업', it.tit], ['지원 내용', it.amount], ['대상', it.target], ['마감', it.end]];
	document.getElementById('course_sum').innerHTML = sum(info);
	document.getElementById('back_detail').setAttribute('href', UI.url('bizDetail', { id: it.id }));
	document.getElementById('ap_name').value = u.name;
	document.getElementById('ap_shop').value = u.shop;
	document.getElementById('ap_phone').value = u.phone;
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.liveCheck(form);
	var before = { 3: function () {
		document.getElementById('confirm_sum').innerHTML = sum(info.concat([['신청자', u.name], ['상호', form.shop.value], ['연락처', form.phone.value], ['남길 말', form.memo.value]]));
	} };
	form.addEventListener('click', function (ev) {
		var n = ev.target.closest('[data-next]'), p = ev.target.closest('[data-prev]');
		if (n) {
			if (!UI.checkForm(form, n.closest('.step_panel'))) return;
			if (before[n.getAttribute('data-next')] && before[n.getAttribute('data-next')]() === false) return;
			UI.goStep(wrap, Number(n.getAttribute('data-next')));
		}
		if (p) UI.goStep(wrap, Number(p.getAttribute('data-prev')));
	});
	form.addEventListener('submit', function (ev) {
		ev.preventDefault();
		var no = 'SP-2612-0' + (100 + Math.floor(Math.random() * 800));
		var mine = App.store.get('sian3_my_apply', []);
		mine.unshift({ id: 'a' + Date.now(), kind: '지원사업', no: no, state: 'ing', date: '2026.12.10', tit: it.tit, sub: '서류 검토 중' });
		App.store.set('sian3_my_apply', mine);
		document.getElementById('done_no').textContent = no;
		document.getElementById('done_sum').innerHTML = sum(info.slice(0, 2).concat([['상태', '서류 검토 중']]));
		UI.goStep(wrap, 4);
	});
});
