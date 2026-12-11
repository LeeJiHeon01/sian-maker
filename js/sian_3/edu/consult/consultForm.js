/* 1:1 컨설팅 예약 : 로그인 확인 → 분야 · 날짜 · 시간 → 가게 정보 → 확인 → 완료 → App.store */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var e = Kit.esc, form = document.getElementById('consult_form'), wrap = document.querySelector('.sub_con .inner');
	var DOW = ['일', '월', '화', '수', '목', '금', '토'];
	function sum(rows) {
		return rows.map(function (r) { return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + Kit.esc(r[0]) + '</dt><dd>' + Kit.esc(r[1] || '-') + '</dd></dl></div>'; }).join('');
	}
	function pick(name, value, title, sub, label, disabled) {
		var id = name + '_' + value.replace(/[^a-z0-9]/gi, '');
		return '<span class="pick_item"><input type="radio" id="' + id + '" name="' + name + '" value="' + e(value) + '" required data-label="' + label + '"' + (disabled ? ' disabled' : '') + '>' +
			'<label for="' + id + '"><b>' + e(title) + '</b><small>' + e(sub) + '</small></label></span>';
	}
	document.getElementById('pick_field').innerHTML = MOCK.consultFields.map(function (f) { return pick('field', f[1], f[1], '1시간 · 무료', '상담 분야'); }).join('');
	var dates = [], d = new Date(2026, 11, 14);
	while (dates.length < 8) { if (d.getDay() > 0 && d.getDay() < 6) dates.push(new Date(d)); d.setDate(d.getDate() + 1); }
	document.getElementById('pick_date').innerHTML = dates.map(function (x) { return pick('date', Kit.formatDate(x, '.'), (x.getMonth() + 1) + '.' + x.getDate(), DOW[x.getDay()] + '요일', '날짜'); }).join('');
	function times() {
		var date = form.querySelector('[name="date"]:checked');
		if (!date) return;
		var seed = Number(date.value.slice(-2));
		document.getElementById('pick_time').innerHTML = MOCK.consultTimes.map(function (t, i) { var full = (seed + i) % 3 === 0; return pick('time', t, t, full ? '예약 찼음' : '가능', '시간', full); }).join('');
	}
	form.addEventListener('change', function (ev) { if (ev.target.name === 'date') times(); });
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.liveCheck(form);
	var u = MOCK.user;
	document.getElementById('cs_shop').value = u.shop;
	document.getElementById('cs_phone').value = u.phone;
	var before = { 3: function () {
		document.getElementById('confirm_sum').innerHTML = sum([['분야', form.querySelector('[name="field"]:checked').value], ['날짜 · 시간', form.querySelector('[name="date"]:checked').value + ' ' + form.querySelector('[name="time"]:checked').value],
			['방식', form.querySelector('[name="mode"]:checked').value], ['상호', form.shop.value], ['연락처', form.phone.value], ['궁금한 점', form.memo.value]]);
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
		var no = 'CS-2612-0' + (30 + Math.floor(Math.random() * 600));
		var mine = App.store.get('sian3_my_consult', []);
		var date = form.querySelector('[name="date"]:checked').value;
		mine.unshift({ id: 'c' + Date.now(), no: no, state: 'ing', field: form.querySelector('[name="field"]:checked').value, date: date, time: form.querySelector('[name="time"]:checked').value, mode: form.querySelector('[name="mode"]:checked').value });
		App.store.set('sian3_my_consult', mine);
		document.getElementById('done_no').textContent = no;
		document.getElementById('done_sum').innerHTML = sum([['날짜 · 시간', date + ' ' + form.querySelector('[name="time"]:checked').value], ['상태', '예약 확정 (전날 문자 안내)']]);
		UI.goStep(wrap, 4);
	});
});
