/* 시안 18 재사용 조각 window.UI : 그리는 함수(공고 줄 · 분야 아코디언 · 현황 · 교육 줄 · 미리보기 · 입주기업 카드 · 알림 줄 · 관련기관 칸) · 아코디언 · 폼 검사 · 관련기관 칸 그리기 (모든 화면) */
(function () {
	'use strict';
	function e(s) { return Kit.esc(s); }
	function ic(n) { return Kit.icon(n); }
	function img(p) { return Kit.imgPath(p); }

	/* ---------- 글자 ---------- */
	function hasBatchim(w) {
		var c = String(w).trim().slice(-1).charCodeAt(0);
		if (c >= 0xAC00 && c <= 0xD7A3) return (c - 0xAC00) % 28 !== 0;
		return /[013678lmnr]$/i.test(String(w).trim());
	}
	function josa(w, pair) { var p = pair.split('/'); return w + (hasBatchim(w) ? p[0] : p[1]); }

	/* ---------- 그리는 함수 ---------- */
	var STATE = { ing: '접수 중', soon: '접수 예정', end: '결과 발표' };
	function bizRow(n) {
		var due = n.dday === null ? '<span class="d_day end">—</span>' : '<span class="d_day">D-' + n.dday + '</span>';
		return '<tr' + (n.dday !== null && n.dday <= 7 ? ' class="due"' : '') + '><td><span class="state ' + n.state + '">' + STATE[n.state] + '</span></td>' +
			'<td class="cate">' + e(n.field) + '</td>' +
			'<td class="tit"><a href="#" data-soon>' + e(n.tit) + '</a></td>' +
			'<td class="txt_num">' + e(n.period) + '</td><td>' + e(n.amount) + '</td><td>' + due + '</td></tr>';
	}
	function supItem(f, i) {
		var open = i === 0, no = Kit.pad(i + 1);
		return '<div class="sup_item">' +
			'<h3><button type="button" class="sup_btn" aria-expanded="' + open + '" aria-controls="sup_p_' + f.key + '" data-photo="' + e(f.photo) + '" data-name="' + e(f.name) + '" data-no="' + no + '">' +
			'<span class="sup_no">' + no + '</span>' + e(f.name) + '<span class="sup_count">공고 ' + f.count + '건</span>' + ic('chevron-down') + '</button></h3>' +
			'<div class="sup_panel" id="sup_p_' + f.key + '" data-state="' + (open ? 'open' : 'closed') + '"' + (open ? '' : ' hidden') + '>' +
			'<p>' + e(f.exp) + '</p><dl><div><dt>대상</dt><dd>' + e(f.target) + '</dd></div><div><dt>지원 규모</dt><dd>' + e(f.limit) + '</dd></div></dl>' +
			'<a href="#" class="link_more" data-soon>' + e(f.name) + ' 보기' + ic('arrow-right') + '</a></div></div>';
	}
	function statItem(s) {
		return '<tr><th scope="row">' + e(s.label) + '</th><td class="txt_num">' + e(s.prev) + '<small>' + e(s.unit) + '</small></td>' +
			'<td class="txt_num"><b>' + e(s.now) + '</b><small>' + e(s.unit) + '</small></td>' +
			'<td><span class="stat_rate"><span class="stat_bar" data-fill="' + s.rate + '"></span><span class="txt_num">+' + s.rate + '%</span></span></td></tr>';
	}
	function eduItem(d, i) {
		return '<li><a href="#" data-soon data-edu="' + i + '"><span class="edu_date"><b>' + e(d.day) + '</b><small>' + e(d.month) + '월 · ' + e(d.week) + '</small></span>' +
			'<span class="edu_body"><span class="state ' + (d.kind === '교육' ? 'ing' : 'soon') + '">' + e(d.kind) + '</span><strong>' + e(d.tit) + '</strong>' +
			'<span class="edu_meta">' + e(d.place) + ' · ' + e(d.seat) + '</span></span>' + ic('arrow-right') + '</a></li>';
	}
	function eduView(d) {
		return '<figure class="edu_img"><img src="' + img(d.photo) + '" alt="' + e(d.tit) + '" width="1200" height="800"></figure>' +
			'<div class="edu_txt"><p class="cate">' + e(d.kind) + ' · ' + e(d.month) + '월 ' + e(d.day) + '일(' + e(d.week) + ')</p><h3>' + e(d.tit) + '</h3><p>' + e(d.exp) + '</p>' +
			'<dl><div><dt>장소</dt><dd>' + e(d.place) + '</dd></div><div><dt>모집</dt><dd>' + e(d.seat) + '</dd></div></dl></div>';
	}
	function tenantCard(t) {
		return '<li><a href="#" data-soon><span class="tenant_img"><img src="' + img(t.photo) + '" alt="" width="900" height="1100" loading="lazy"></span>' +
			'<span class="cate">' + e(t.field) + ' · ' + e(t.since) + '</span><strong>' + e(t.name) + '</strong><span class="tenant_exp">' + e(t.exp) + '</span>' +
			'<span class="tenant_where">' + ic('map-pin') + e(t.room) + '</span></a></li>';
	}
	function boardRow(b) {
		return '<li><a href="#" data-soon>' + (b.pin ? '<span class="state ing">고정</span>' : '') + '<strong>' + e(b.tit) + '</strong><span class="board_date txt_num">' + e(b.date) + '</span></a></li>';
	}
	function orgCell(o) {
		return '<li><a href="#" data-soon target="_blank" rel="noopener" aria-label="' + e(o[1]) + ' (새 창)"><img src="' + img('sian_18/org/' + o[0] + '.svg') + '" alt="' + e(o[1]) + '" loading="lazy">' + ic('external-link') + '</a></li>';
	}

	/* ---------- 아코디언 : 하나만 열림, 연 항목을 알려 줌 ---------- */
	function initAccordion(box, onOpen) {
		var btns = App.qa('[aria-controls]', box);
		btns.forEach(function (b) {
			b.addEventListener('click', function () {
				if (b.getAttribute('aria-expanded') === 'true') return;
				btns.forEach(function (o) {
					if (o === b || o.getAttribute('aria-expanded') !== 'true') return;
					o.setAttribute('aria-expanded', 'false');
					Kit.slidePanel(document.getElementById(o.getAttribute('aria-controls')), false);
				});
				b.setAttribute('aria-expanded', 'true');
				Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), true);
				if (onOpen) onOpen(b);
			});
		});
	}

	/* ---------- 폼 검사 ---------- */
	var CHECKS = {
		email: [/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/, '이메일 형식이 맞지 않습니다. 예) name@company.co.kr'],
		tel: [/^0\d{1,2}-?\d{3,4}-?\d{4}$/, '전화번호 형식이 맞지 않습니다. 예) 033-912-4500'],
		biz: [/^\d{3}-?\d{2}-?\d{5}$/, '사업자등록번호 10자리를 입력해 주세요. 예) 222-82-01234']
	};
	function labelOf(f) {
		var l = f.id && document.querySelector('label[for="' + f.id + '"]');
		if (l) return l.textContent.replace('필수', '').replace(/[*\s]+$/, '').trim();
		return '항목';
	}
	function setError(f, msg) {
		var bid = (f.id || f.name) + '_err', box = document.getElementById(bid);
		if (!msg) {
			if (box) box.remove();
			f.removeAttribute('aria-invalid'); f.removeAttribute('aria-describedby');
			return;
		}
		if (!box) {
			box = document.createElement('p');
			box.className = 'form_err';
			box.id = bid;
			(f.closest('.designChk') || f).insertAdjacentElement('afterend', box);
		}
		box.innerHTML = ic('circle-alert') + e(msg);
		f.setAttribute('aria-invalid', 'true'); f.setAttribute('aria-describedby', bid);
	}
	function checkField(f) {
		if (f.disabled || f.type === 'hidden' || f.type === 'submit') return '';
		var v = f.type === 'checkbox' ? null : f.value.trim(), name = labelOf(f);
		if (f.required) {
			if (f.type === 'checkbox' && !f.checked) return josa(name, '에/에') + ' 동의해 주세요.';
			if (v === '') return josa(name, '을/를') + ' 입력해 주세요.';
		}
		var rule = f.getAttribute('data-check');
		if (v && rule && CHECKS[rule] && !CHECKS[rule][0].test(v)) return CHECKS[rule][1];
		return '';
	}
	function checkForm(form) {
		var first = null;
		App.qa('input, select, textarea', form).forEach(function (f) {
			var m = checkField(f);
			setError(f, m);
			if (m && !first) first = f;
		});
		if (first) { first.focus(); App.toast('입력한 내용을 확인해 주세요.'); return false; }
		return true;
	}
	function liveCheck(form) {
		form.addEventListener('focusout', function (ev) {
			var f = ev.target;
			if (!f.matches('input, select, textarea') || f.type === 'checkbox') return;
			if (f.value.trim() === '' && !f.hasAttribute('aria-invalid')) return;
			var m = checkField(f);
			if (m) setError(f, m);
		});
		form.addEventListener('input', function (ev) { var f = ev.target; if (f.hasAttribute('aria-invalid') && !checkField(f)) setError(f, ''); });
		form.addEventListener('change', function (ev) { var f = ev.target; if (f.hasAttribute('aria-invalid')) setError(f, checkField(f)); });
	}

	window.UI = {
		josa: josa, bizRow: bizRow, supItem: supItem, statItem: statItem, eduItem: eduItem, eduView: eduView,
		tenantCard: tenantCard, boardRow: boardRow, orgCell: orgCell, initAccordion: initAccordion,
		checkForm: checkForm, liveCheck: liveCheck, setError: setError
	};

	/* 관련기관 칸 : 모든 화면 바닥 위 */
	document.addEventListener('DOMContentLoaded', function () {
		var list = document.querySelector('[data-org-list]');
		if (list) list.innerHTML = MOCK.orgs.map(orgCell).join('');
	});
})();
