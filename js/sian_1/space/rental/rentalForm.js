/* 대관 신청 : 로그인 확인 → 공간 · 날짜 · 시간 → 신청자 → 확인 → 완료 → App.store 에 저장해 대관 내역으로 */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var e = Kit.esc, form = document.getElementById('rental_form'), wrap = document.querySelector('.sub_con .inner');
	var DOW = ['일', '월', '화', '수', '목', '금', '토'];
	function sum(rows) {
		return rows.map(function (r) {
			return '<div class="dl_tb_row"><dl class="dl_tb"><dt>' + Kit.esc(r[0]) + '</dt><dd>' + Kit.esc(r[1] || '-') + '</dd></dl></div>';
		}).join('');
	}
	function pick(name, value, title, sub, label, disabled, checked) {
		var id = name + '_' + value.replace(/[^a-z0-9]/gi, '');
		return '<span class="pick_item"><input type="radio" id="' + id + '" name="' + name + '" value="' + e(value) + '" required data-label="' + label + '"' + (disabled ? ' disabled' : '') + (checked ? ' checked' : '') + '>' +
			'<label for="' + id + '"><b>' + e(title) + '</b><small>' + e(sub) + '</small></label></span>';
	}
	var want = App.getParam('room');
	document.getElementById('pick_room').innerHTML = MOCK.rooms.map(function (r) {
		return pick('room', r.id, r.name, r.info + ' · ' + UI.won(r.fee) + '/시간', '공간', false, r.id === want);
	}).join('');
	var dates = [], d = new Date(2026, 11, 13);
	while (dates.length < 10) {
		if (d.getDay() !== 0) dates.push(new Date(d));
		d.setDate(d.getDate() + 1);
	}
	document.getElementById('pick_date').innerHTML = dates.map(function (x, i) {
		var v = Kit.formatDate(x, '.');
		return pick('date', v, (x.getMonth() + 1) + '.' + x.getDate(), DOW[x.getDay()] + '요일', '날짜', false, false);
	}).join('');
	function times() {
		var room = form.querySelector('[name="room"]:checked'), date = form.querySelector('[name="date"]:checked');
		var box = document.getElementById('pick_time');
		if (!room || !date) return;
		var seed = room.value.charCodeAt(1) + Number(date.value.slice(-2));
		var sat = new Date(date.value.replace(/\./g, '-')).getDay() === 6;
		box.innerHTML = MOCK.slotTimes.map(function (t, i) {
			var off = sat && i === 3;
			var used = !off && (seed + i) % 3 === 0;
			return pick('time', t, t, off ? '토요일 휴관 시간' : (used ? '이미 예약됨' : '예약 가능'), '시간', used || off, false);
		}).join('');
		App.toast('남은 시간을 불러왔습니다.');
	}
	form.addEventListener('change', function (ev) { if (ev.target.name === 'room' || ev.target.name === 'date') times(); });
	if (want) times();
	UI.initAgree(form.querySelector('[data-agree-wrap]'));
	UI.liveCheck(form);
	function hours() { var v = form.querySelector('[name="time"]:checked').value; return Number(v.slice(8, 10)) - Number(v.slice(0, 2)); }
	function room() { var v = form.querySelector('[name="room"]:checked').value; return MOCK.rooms.filter(function (r) { return r.id === v; })[0]; }
	var before = {
		2: function () { var r = room(); document.getElementById('rt_people').max = r.cap; document.getElementById('rt_people').setAttribute('placeholder', '최대 ' + r.cap); },
		3: function () {
			var r = room(), n = Number(form.people.value);
			if (n > r.cap) { UI.setError(form.people, r.name + ' 정원은 ' + r.cap + '명입니다.'); form.people.focus(); return false; }
			if (n < 3) { UI.setError(form.people, '3명 이상이어야 빌릴 수 있습니다.'); form.people.focus(); return false; }
			document.getElementById('confirm_sum').innerHTML = sum([['공간', r.name + ' (' + r.info + ')'], ['날짜', form.querySelector('[name="date"]:checked').value], ['시간', form.querySelector('[name="time"]:checked').value],
				['모임', form.group.value + ' · ' + n + '명'], ['연락처', form.phone.value], ['이용 목적', form.purpose.value], ['대관료', UI.won(r.fee * hours()) + ' (가람시민 · 등록 동아리는 50% 감면)']]);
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
		var r = room(), no = 'RT-2612-0' + (60 + Math.floor(Math.random() * 300));
		var date = form.querySelector('[name="date"]:checked').value, time = form.querySelector('[name="time"]:checked').value;
		var mine = App.store.get('sian1_my_rentals', []);
		mine.unshift({ id: 'b' + Date.now(), no: no, state: 'wait', room: r.name, date: date, time: time, people: Number(form.people.value), purpose: form.group.value });
		App.store.set('sian1_my_rentals', mine);
		document.getElementById('done_no').textContent = no;
		document.getElementById('done_sum').innerHTML = sum([['공간', r.name], ['날짜 · 시간', date + ' ' + time], ['상태', '승인 기다림']]);
		UI.goStep(wrap, 4);
	});
});
