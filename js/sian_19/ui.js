/* 시안 19 재사용 조각 window.UI : 그리는 함수(이번 호 줄 · 목적별 링크 · 기술 줄 · 성과 카드 · 공고 줄 · 시설 줄 · 담당자 · 공지 · 관련기관) · 고르기 묶음 · 폼 검사 (모든 화면) */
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
	function issueItem(a, i) {
		return '<li><a href="#" data-soon><span class="cate">' + e(a.cate) + '</span>' +
			'<strong>' + e(a.tit) + '</strong><span class="issue_exp">' + e(a.exp) + '</span></a></li>';
	}
	function pickLink(l) {
		return '<li><a href="#" data-soon><strong>' + e(l[0]) + '</strong> <span>' + e(l[1]) + '</span></a></li>';
	}
	function techRow(t) {
		return '<tr><td class="cate">' + e(t.field) + '</td><td class="tit"><a href="#" data-soon>' + e(t.tit) + '</a></td>' +
			'<td class="meta txt_num">' + e(t.patent) + '</td><td>' + e(t.way) + '</td><td>' + e(t.lab) + '</td></tr>';
	}
	function storyCard(s, i) {
		return '<article class="story_card' + (i === 0 ? ' story_main' : '') + '"><a href="#" data-soon><span class="story_img"><img src="' + img(s.photo) + '" alt="" loading="lazy"></span>' +
			'<span class="story_body"><span class="cate">' + e(s.cate) + '</span><strong>' + e(s.tit) + '</strong><span class="meta">' + e(s.meta) + '</span></span></a></article>';
	}
	function storyView(list) {
		return storyCard(list[0], 0) + '<div class="story_side">' + list.slice(1).map(function (x) { return storyCard(x, 1); }).join('') + '</div>';
	}
	function callRow(c) {
		return '<li><a href="#" data-soon><span class="call_dday"><small>D-</small>' + c.dday + '</span>' +
			'<span class="call_body"><strong>' + e(c.tit) + '</strong><span class="meta">' + e(c.org) + ' · ' + e(c.date) + ' 마감</span></span>' +
			'<span class="state ing">접수 중</span>' + ic('arrow-right') + '</a></li>';
	}
	function facRow(f) {
		return '<article class="fac_row"><figure class="fac_img"><img src="' + img(f.photo) + '" alt="' + e(f.tit) + ' 내부" loading="lazy"></figure>' +
			'<div class="fac_txt"><h3>' + e(f.tit) + '</h3><p>' + e(f.exp) + '</p>' +
			'<p class="fac_facts">' + f.facts.map(function (x) { return e(x[0]) + ' <b>' + e(x[1]) + '</b>'; }).join(', ') + '</p>' +
			'<a href="#" class="link_more" data-soon>' + e(f.tit) + ' 예약 안내' + ic('arrow-right') + '</a></div></article>';
	}
	function contactRow(c) {
		return '<div><dt>' + e(c.work) + '</dt><dd>' + e(c.team) + '</dd><dd><a href="tel:' + c.tel.replace(/-/g, '') + '" class="txt_num">' + e(c.tel) + '</a></dd></div>';
	}
	function noticeView(list) {
		var f = list[0];
		return '<a href="#" class="notice_main" data-soon><span class="meta txt_num">' + e(f.date) + '</span><strong>' + e(f.tit) + '</strong><span>' + e(f.exp) + '</span></a>' +
			'<ul class="notice_list">' + list.slice(1).map(function (n) {
				return '<li><a href="#" data-soon><strong>' + e(n.tit) + '</strong><span class="meta txt_num">' + e(n.date) + '</span></a></li>';
			}).join('') + '</ul>';
	}
	function orgCell(o) {
		return '<li><a href="#" data-soon aria-label="' + e(o[1]) + ' (새 창)"><img src="' + img('sian_19/org/' + o[0] + '.svg') + '" alt="' + e(o[1]) + '" loading="lazy"></a></li>';
	}

	/* ---------- 고르기 묶음 : aria-pressed 하나만 ---------- */
	function bindPick(group, fn) {
		var btns = App.qa('[aria-pressed]', group);
		btns.forEach(function (b) {
			b.addEventListener('click', function () {
				btns.forEach(function (o) { o.setAttribute('aria-pressed', o === b ? 'true' : 'false'); });
				fn(b);
			});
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
	function checkField(f) {
		if (f.type === 'submit') return '';
		if (f.required && f.type === 'checkbox' && !f.checked) return josa(labelOf(f), '에/에') + ' 동의해 주세요.';
		if (f.required && f.type !== 'checkbox' && !f.value.trim()) return josa(labelOf(f), '을/를') + ' 입력해 주세요.';
		if (f.type === 'email' && f.value.trim() && !/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(f.value.trim())) return '이메일 형식이 맞지 않습니다. 예) name@company.co.kr';
		return '';
	}
	function checkForm(form) {
		var first = null;
		App.qa('input, select, textarea', form).forEach(function (f) { var m = checkField(f); setError(f, m); if (m && !first) first = f; });
		if (first) { first.focus(); App.toast('입력한 내용을 확인해 주세요.'); return false; }
		return true;
	}

	window.UI = {
		josa: josa, issueItem: issueItem, pickLink: pickLink, techRow: techRow, storyCard: storyCard, storyView: storyView, callRow: callRow,
		facRow: facRow, contactRow: contactRow, noticeView: noticeView, orgCell: orgCell, bindPick: bindPick,
		checkForm: checkForm, setError: setError
	};
	document.addEventListener('DOMContentLoaded', function () {
		var list = document.querySelector('[data-org-list]');
		if (list) list.innerHTML = MOCK.orgs.map(orgCell).join('');
	});
})();
