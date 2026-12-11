/* 대관 현황 : 날짜 칩(10일, 일요일 휴관) → 공간 × 시간 현황표 */
document.addEventListener('DOMContentLoaded', function () {
	var DOW = ['일', '월', '화', '수', '목', '금', '토'];
	var chips = document.getElementById('date_chips'), rows = document.getElementById('status_rows'), cap = document.getElementById('status_cap');
	var days = [], d = new Date(2026, 11, 10);
	while (days.length < 7) { if (d.getDay() !== 0) days.push(new Date(d)); d.setDate(d.getDate() + 1); }
	chips.innerHTML = days.map(function (x, i) {
		return '<button type="button" class="cate_chip" data-value="' + i + '" aria-pressed="' + (i === 0 ? 'true' : 'false') + '">' + (x.getMonth() + 1) + '.' + x.getDate() + ' (' + DOW[x.getDay()] + ')' + (i === 0 ? '<span>오늘</span>' : '') + '</button>';
	}).join('');
	function draw(i) {
		var x = days[i], sat = x.getDay() === 6;
		cap.textContent = (x.getMonth() + 1) + '월 ' + x.getDate() + '일 공간별 시간대 이용 현황';
		rows.innerHTML = MOCK.rooms.map(function (r, n) {
			var slots = r.slots.map(function (s, k) {
				if (sat && k === 3) return ['used', ''];
				if (i === 0) return s;
				var v = (n + k + i * 2) % 4;
				return v === 0 ? ['used', ''] : (v === 1 && s[0] === 'class' ? s : ['able', '']);
			});
			return UI.spaceRow({ name: r.name, info: r.info, slots: slots });
		}).join('');
		Kit.stagger(rows);
	}
	UI.bindChips(chips, function (v) { draw(Number(v)); });
	draw(0);
});
