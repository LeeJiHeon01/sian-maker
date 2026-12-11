/* 수강 신청 : 로그인 확인 → 3단계(동의 → 정보 → 확인) → 완료(신청번호) → App.store 에 저장해 수강 내역으로 */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var id = App.getParam('id');
	var c = MOCK.courses.filter(function (x) { return x.id === id && x.type !== 'online' && x.state !== 'end'; })[0] ||
		MOCK.courses.filter(function (x) { return x.type === 'regular' && x.state === 'ing'; })[0];
	var u = MOCK.user, form = document.getElementById('apply_form'), wrap = document.querySelector('.sub_con .inner');
	function sum(rows) {
		return rows.map(function (r) {
			return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + Kit.esc(r[0]) + '</dt><dd>' + Kit.esc(r[1] || '-') + '</dd></dl></div>';
		}).join('');
	}
	var info = [['강좌', c.tit], ['기간', c.period || c.date], ['시간', c.when], ['장소', c.place], ['수강료', c.fee ? UI.won(c.fee) : '무료'], ['남은 자리', c.seatTxt]];
	document.getElementById('course_sum').innerHTML = sum(info);
	document.getElementById('back_detail').setAttribute('href', UI.url('regularDetail', { id: c.id }));
	document.getElementById('ap_name').value = u.name;
	document.getElementById('ap_phone').value = u.phone;
	document.getElementById('ap_email').value = u.email;
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.liveCheck(form);
	var before = {
		3: function () {
			var dc = form.querySelector('[name="discount"]:checked').value;
			document.getElementById('confirm_sum').innerHTML = sum(info.slice(0, 5).concat([['신청자', u.name], ['휴대전화', form.phone.value], ['감면', dc || '해당 없음'], ['남길 말', form.memo.value]]));
		}
	};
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
		var no = 'GR-2612-0' + (400 + Math.floor(Math.random() * 500));
		var mine = App.store.get('sian2_my_courses', []);
		mine.unshift({ id: 'a' + Date.now(), course: c.id, no: no, state: c.state === 'wait' ? 'wait' : 'ing', date: '2026.12.10', tit: c.tit, period: c.period || c.date, fee: c.fee });
		App.store.set('sian2_my_courses', mine);
		document.getElementById('done_no').textContent = no;
		document.getElementById('done_sum').innerHTML = sum(info.slice(0, 3).concat([['상태', c.state === 'wait' ? '대기 접수 (자리가 나면 문자로 알림)' : '수강료 납부 기다림']]));
		UI.goStep(wrap, 4);
	});
});
