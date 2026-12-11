/* 상담 예약 내역 : 로그인 확인 · 회원 요약 · 상태 칩 · 내역 · 취소(확인 창) */
document.addEventListener('DOMContentLoaded', function () {
	if (!UI.needLogin()) return;
	var e = Kit.esc, ic = Kit.icon, u = MOCK.user;
	var KEY = 'sian3_my_consult', CANCEL = KEY + '_cancel';
	function all() {
		var gone = App.store.get(CANCEL, []);
		return App.store.get(KEY, []).concat(MOCK.myConsults).map(function (x) { if (gone.indexOf(x.id) > -1) x.state = 'cancel'; return x; });
	}
	var TXT = { ing: '진행 중', end: '끝남', cancel: '취소함' }, CLS = { ing: 'ing', end: 'end', cancel: 'end' };
	document.getElementById('my_name').textContent = u.name + ' 님';
	document.getElementById('my_meta').textContent = u.shop + ' · ' + u.id + ' · ' + u.joined + ' 가입';
	document.getElementById('cnt_course').textContent = App.store.get('sian3_my_apply', []).length + MOCK.myApplies.length;
	document.getElementById('cnt_rental').textContent = App.store.get('sian3_my_consult', []).length + MOCK.myConsults.length;
	var chips = document.getElementById('cate_list'), cur = '';
	chips.innerHTML = UI.chips([['', '전체'], ['now', '진행 중'], ['past', '지난 내역']]);
	var L = UI.initList({ list: document.getElementById('list'), count: document.getElementById('list_count'), pager: document.getElementById('pager'), per: 6, items: pick(), render: row, empty: '예약한 상담이 없습니다.' });
	function pick() { return all().filter(function (x) { return !cur || (cur === 'now' ? x.state === 'ing' : x.state !== 'ing'); }); }
	function row(x) {
		var btn = x.state === 'ing' ? '<button type="button" class="btn btn-line-danger sm" data-cancel="' + x.id + '"><span>예약 취소</span></button>' : '';
		return '<li><div class="row_box"><span class="row_body"><span class="row_top"><span class="badge state ' + CLS[x.state] + '">' + TXT[x.state] + '</span><span class="total">예약번호 ' + e(x.no) + '</span></span>' +
			'<strong>' + e(x.field) + ' 상담</strong><span class="row_meta"><span>' + ic('calendar') + e(x.date) + ' ' + e(x.time) + '</span><span>' + e(x.mode) + '</span></span></span><span class="row_end">' + btn + '</span></div></li>';
	}
	UI.bindChips(chips, function (v) { cur = v; L.set(pick()); });
	document.getElementById('list').addEventListener('click', function (ev) {
		var b = ev.target.closest('[data-cancel]');
		if (!b) return;
		UI.confirm('이 상담 예약을 취소할까요?', '예약 취소', true, '예약 취소').then(function (ok) {
			if (!ok) return;
			var gone = App.store.get(CANCEL, []); gone.push(b.getAttribute('data-cancel')); App.store.set(CANCEL, gone);
			App.toast('예약을 취소했습니다.'); L.set(pick());
		});
	});
});
