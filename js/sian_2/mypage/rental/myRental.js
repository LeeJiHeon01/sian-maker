/* 대관 내역 : 로그인 확인 · 회원 요약 · 상태 칩 · 내역 · 대관 취소(확인 창) */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var e = Kit.esc, ic = Kit.icon, u = MOCK.user;
	var KEY = 'sian2_my_rentals', CANCEL = KEY + '_cancel';
	function all() {
		var gone = App.store.get(CANCEL, []);
		return App.store.get(KEY, []).concat(MOCK.myRentals).map(function (x) { if (gone.indexOf(x.id) > -1) x.state = 'cancel'; return x; });
	}
	var TXT = { ing: '승인됨', wait: '승인 기다림', end: '이용 끝', cancel: '취소함' };
	var CLS = { ing: 'ing', wait: 'wait', end: 'end', cancel: 'end' };
	document.getElementById('my_name').textContent = u.name + ' 님';
	document.getElementById('my_meta').textContent = u.id + ' · ' + u.joined + ' 가입';
	document.getElementById('cnt_course').textContent = App.store.get('sian2_my_courses', []).length + MOCK.myCourses.length;
	document.getElementById('cnt_rental').textContent = App.store.get('sian2_my_rentals', []).length + MOCK.myRentals.length;
	var chips = document.getElementById('cate_list');
	chips.innerHTML = UI.chips([['', '전체'], ['now', '진행 · 예정'], ['past', '지난 내역']]);
	var cur = '';
	var L = UI.initList({ list: document.getElementById('list'), count: document.getElementById('list_count'), pager: document.getElementById('pager'), per: 6, items: pick(), render: row, empty: '신청한 대관이 없습니다.' });
	function pick() {
		return all().filter(function (x) { return !cur || (cur === 'now' ? (x.state === 'ing' || x.state === 'wait') : (x.state === 'end' || x.state === 'cancel')); });
	}
	function row(x) {
		var btn = (x.state === 'ing' || x.state === 'wait') ? '<button type="button" class="btn btn-line-danger sm" data-cancel="' + x.id + '">대관 취소</button>' : '';
		return '<li><div class="row_box"><span class="row_body"><span class="row_top"><span class="badge state ' + CLS[x.state] + '">' + TXT[x.state] + '</span><span class="total">신청번호 ' + e(x.no) + '</span></span>' +
			'<strong>' + e(x.room) + ' · ' + e(x.date) + '</strong>' +
			'<span class="row_meta"><span>' + ic('clock') + e(x.time) + '</span><span>' + ic('users') + x.people + '명</span><span>' + e(x.purpose) + '</span></span></span>' +
			'<span class="row_end">' + btn + '</span></div></li>';
	}
	UI.bindChips(chips, function (v) { cur = v; L.set(pick()); });
	document.getElementById('list').addEventListener('click', function (ev) {
		var b = ev.target.closest('[data-cancel]');
		if (b) {
			var it = all().filter(function (x) { return x.id === b.getAttribute('data-cancel'); })[0];
			UI.confirm('' + it.room + ' ' + it.date + ' 대관을 취소할까요?', '대관 취소', true, '대관 취소').then(function (ok) {
				if (!ok) return;
				var gone = App.store.get(CANCEL, []); gone.push(it.id); App.store.set(CANCEL, gone);
				App.toast('대관을 취소했습니다.');
				L.set(pick());
			});
		}
		if (ev.target.closest('[data-cert]')) App.toast('시안에서는 증명서를 인쇄 화면만 보여 드립니다.');
	});
});
