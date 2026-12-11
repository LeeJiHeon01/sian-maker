/* 수강 내역 : 로그인 확인 · 회원 요약 · 상태 칩 · 내역 · 수강 취소(확인 창) */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var e = Kit.esc, ic = Kit.icon, u = MOCK.user;
	var KEY = 'sian1_my_courses', CANCEL = KEY + '_cancel';
	function all() {
		var gone = App.store.get(CANCEL, []);
		return App.store.get(KEY, []).concat(MOCK.myCourses).map(function (x) { if (gone.indexOf(x.id) > -1) x.state = 'cancel'; return x; });
	}
	var TXT = { ing: '수강 예정', wait: '대기 접수', end: '수강 끝', cancel: '취소함' };
	var CLS = { ing: 'ing', wait: 'wait', end: 'end', cancel: 'end' };
	document.getElementById('my_name').textContent = u.name + ' 님';
	document.getElementById('my_meta').textContent = u.id + ' · ' + u.joined + ' 가입';
	document.getElementById('cnt_course').textContent = App.store.get('sian1_my_courses', []).length + MOCK.myCourses.length;
	document.getElementById('cnt_rental').textContent = App.store.get('sian1_my_rentals', []).length + MOCK.myRentals.length;
	var chips = document.getElementById('cate_list');
	chips.innerHTML = UI.chips([['', '전체'], ['now', '진행 · 예정'], ['past', '지난 내역']]);
	var cur = '';
	var L = UI.initList({ list: document.getElementById('list'), count: document.getElementById('list_count'), pager: document.getElementById('pager'), per: 6, items: pick(), render: row, empty: '신청한 강좌가 없습니다.' });
	function pick() {
		return all().filter(function (x) { return !cur || (cur === 'now' ? (x.state === 'ing' || x.state === 'wait') : (x.state === 'end' || x.state === 'cancel')); });
	}
	function row(x) {
		var c = MOCK.courses.filter(function (k) { return k.id === x.course; })[0];
		var btn = (x.state === 'ing' || x.state === 'wait') ? '<button type="button" class="btn btn-line-danger sm" data-cancel="' + x.id + '">수강 취소</button>'
			: (x.state === 'end' ? '<button type="button" class="btn btn-line-dark sm" data-cert>' + ic('printer') + '수강 증명서</button>' : '');
		return '<li><div class="row_box"><span class="row_body"><span class="row_top"><span class="badge state ' + CLS[x.state] + '">' + TXT[x.state] + '</span><span class="total">신청번호 ' + e(x.no) + '</span></span>' +
			'<strong>' + (c ? '<a href="' + UI.url('regularDetail', { id: c.id }) + '">' + e(x.tit) + '</a>' : e(x.tit)) + '</strong>' +
			'<span class="row_meta"><span>' + ic('calendar') + e(x.period) + '</span><span>수강료 ' + (x.fee ? UI.won(x.fee) : '무료') + '</span><span>신청일 ' + e(x.date) + '</span></span></span>' +
			'<span class="row_end">' + btn + '</span></div></li>';
	}
	UI.bindChips(chips, function (v) { cur = v; L.set(pick()); });
	document.getElementById('list').addEventListener('click', function (ev) {
		var b = ev.target.closest('[data-cancel]');
		if (b) {
			var it = all().filter(function (x) { return x.id === b.getAttribute('data-cancel'); })[0];
			UI.confirm('「' + it.tit + '」 수강을 취소할까요? 환불 기준에 따라 수강료를 돌려 드립니다.', '수강 취소', true, '수강 취소').then(function (ok) {
				if (!ok) return;
				var gone = App.store.get(CANCEL, []); gone.push(it.id); App.store.set(CANCEL, gone);
				App.toast('수강을 취소했습니다.');
				L.set(pick());
			});
		}
		if (ev.target.closest('[data-cert]')) App.toast('시안에서는 증명서를 인쇄 화면만 보여 드립니다.');
	});
});
