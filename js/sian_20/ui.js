/* 시안 20 재사용 조각 window.UI : 그리는 함수(축제 판 · 달력 줄 · 코스 판 · 예약 줄 · 안내소 · 알림 카드 · 관련기관) · 사진 아코디언 · 폼 검사 (모든 화면) */
(function () {
	'use strict';
	function e(s) { return Kit.esc(s); }
	function ic(n) { return Kit.icon(n); }
	function img(p) { return Kit.imgPath(p); }

	function hasBatchim(w) {
		var c = String(w).trim().slice(-1).charCodeAt(0);
		if (c >= 0xAC00 && c <= 0xD7A3) return (c - 0xAC00) % 28 !== 0;
		return /[013678lmnr]$/i.test(String(w).trim());
	}
	function josa(w, pair) { var p = pair.split('/'); return w + (hasBatchim(w) ? p[0] : p[1]); }

	/* ---------- 그리는 함수 ---------- */
	function festItem(f, i) {
		return '<li' + (i === 0 ? ' class="on"' : '') + '><a href="#" data-soon data-fest="' + i + '">' +
			'<img src="' + img(f.photo) + '" alt="" width="1400" height="933">' +
			'<span class="fest_name">' + e(f.name) + '</span>' +
			'<span class="fest_info"><span class="fest_date txt_num">' + e(f.date) + '</span><strong>' + e(f.name) + '</strong>' +
			'<span class="fest_exp">' + e(f.exp) + '</span><span class="fest_place">' + ic('map-pin') + e(f.place) + '</span></span></a></li>';
	}
	function calRow(t) {
		return '<li><span class="cal_name">' + e(t.name) + '</span><span class="cal_track"><span class="cal_bar" data-start="' + t.start + '" data-len="' + t.len + '"></span></span></li>';
	}
	function coursePanel(c) {
		return '<div class="course_wrap"><figure class="course_img"><img src="' + img(c.photo) + '" alt="" loading="lazy"></figure>' +
			'<div class="course_body"><h3>' + e(c.tit) + '</h3><p class="course_time">' + e(c.time) + '</p><ol class="stop_list">' +
			c.stops.map(function (s, i) {
				return '<li><span class="stop_num" aria-hidden="true">' + (i + 1) + '</span><div><p class="stop_time txt_num">' + e(s[0]) + '</p><strong>' + e(s[1]) + '</strong><p>' + e(s[2]) + '</p></div></li>';
			}).join('') + '</ol></div></div>';
	}
	function rsvRow(x) {
		var full = x.left === 0;
		return '<tr><th scope="row">' + e(x.name) + '</th><td>' + e(x.when) + '</td>' +
			'<td><span class="seat"><span class="seat_bar" data-fill="' + (x.left / x.total).toFixed(3) + '"></span><span class="txt_num">' + (full ? '마감' : x.left + ' / ' + x.total + '석') + '</span></span></td>' +
			'<td class="txt_num">' + e(x.price) + '</td><td>' + (full ? '<span class="state end">마감</span>' : '<a href="#" class="btn btn-primary sm" data-soon>예약</a>') + '</td></tr>';
	}
	function centerItem(c) {
		return '<li><strong>' + e(c.name) + '</strong><span>' + e(c.hours) + ' · ' + e(c.note) + '</span><a href="tel:' + c.tel.replace(/-/g, '') + '" class="txt_num">' + ic('phone') + e(c.tel) + '</a></li>';
	}
	function newsCard(n) {
		return '<li><a href="#" data-soon><span class="cate">' + e(n.cate) + '</span><strong>' + e(n.tit) + '</strong><span class="news_date txt_num">' + e(n.date) + '</span><span class="news_go">' + ic('arrow-up-right') + '</span></a></li>';
	}
	function orgCell(o) {
		return '<li><a href="#" data-soon aria-label="' + e(o[1]) + ' (새 창)"><img src="' + img('sian_20/org/' + o[0] + '.svg') + '" alt="' + e(o[1]) + '">' + ic('external-link') + '</a></li>';
	}

	/* ---------- 사진 아코디언 : 올리거나 포커스한 칸만 넓게 ---------- */
	function initFest(list) {
		var items = App.qa('li', list);
		items.forEach(function (li) {
			function pick() { items.forEach(function (o) { o.classList.toggle('on', o === li); }); }
			li.addEventListener('mouseenter', pick);
			li.querySelector('a').addEventListener('focus', pick);
		});
	}

	/* ---------- 폼 검사 ---------- */
	function labelOf(f) {
		var l = f.id && document.querySelector('label[for="' + f.id + '"]');
		return l ? l.textContent.replace('필수', '').replace(/[*\s]+$/, '').trim() : '항목';
	}
	function setError(f, msg) {
		var bid = (f.id || f.name) + '_err', box = document.getElementById(bid);
		if (!msg) { if (box) box.remove(); f.removeAttribute('aria-invalid'); f.removeAttribute('aria-describedby'); return; }
		if (!box) { box = document.createElement('p'); box.className = 'form_err'; box.id = bid; (f.closest('.designChk') || f).insertAdjacentElement('afterend', box); }
		box.innerHTML = ic('circle-alert') + e(msg);
		f.setAttribute('aria-invalid', 'true'); f.setAttribute('aria-describedby', bid);
	}
	function checkForm(form) {
		var first = null;
		App.qa('input, select, textarea', form).forEach(function (f) {
			var m = '';
			if (f.required && f.type === 'checkbox' && !f.checked) m = josa(labelOf(f), '에/에') + ' 동의해 주세요.';
			else if (f.required && f.type !== 'checkbox' && !f.value.trim()) m = josa(labelOf(f), '을/를') + ' 입력해 주세요.';
			setError(f, m);
			if (m && !first) first = f;
		});
		if (first) { first.focus(); App.toast('입력한 내용을 확인해 주세요.'); return false; }
		return true;
	}

	window.UI = {
		josa: josa, festItem: festItem, calRow: calRow, coursePanel: coursePanel, rsvRow: rsvRow, centerItem: centerItem,
		newsCard: newsCard, orgCell: orgCell, initFest: initFest, checkForm: checkForm, setError: setError
	};
	document.addEventListener('DOMContentLoaded', function () {
		var list = document.querySelector('[data-org-list]');
		if (list) list.innerHTML = MOCK.orgs.map(orgCell).join('');
	});
})();
