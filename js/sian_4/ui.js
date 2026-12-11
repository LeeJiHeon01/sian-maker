/* 시안 4 재사용 조각 window.UI : 그리는 함수(사업영역 칸 · 경쟁력 줄 · 프로젝트 카드 · 고객사 칸) · 폼 검사 · 맨 위로 진행률 원 (모든 화면) */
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
	function bizCol(b) {
		return '<li class="biz_col"><a href="#" data-soon class="biz_link">' +
			'<span class="biz_img"><img src="' + img(b.photo) + '" alt="" width="1000" height="667" loading="lazy"></span>' +
			'<span class="biz_body"><span class="biz_num">' + e(b.no) + ' <small>' + e(b.en) + '</small></span>' +
			'<strong>' + e(b.name) + '</strong><span class="biz_more"><span class="biz_exp">' + e(b.exp) + '</span>' +
			'<span class="biz_tags">' + b.tags.map(function (t) { return '<span>' + e(t) + '</span>'; }).join('') + '</span>' +
			'<span class="biz_go">자세히 보기' + ic('arrow-up-right') + '</span></span></span></a></li>';
	}
	function powerRow(p) {
		var bar = '';
		if (p.bar) {
			var max = Math.max.apply(null, p.bar.map(function (b) { return b[1]; }));
			bar = '<dl class="power_bar">' + p.bar.map(function (b, i) {
				return '<div' + (i === p.bar.length - 1 ? ' class="on"' : '') + '><dt>' + e(b[0]) + '</dt><dd><span data-fill="' + (b[1] / max).toFixed(3) + '"></span><b>' + e(b[1]) + '</b></dd></div>';
			}).join('') + '</dl>';
		}
		return '<li><p class="power_num"><strong>' + e(p.num) + '</strong><span>' + e(p.unit) + '</span></p>' +
			'<div class="power_txt"><h3>' + e(p.tit) + '</h3><p>' + e(p.exp) + '</p>' + bar + '<small>' + e(p.basis) + '</small></div></li>';
	}
	function pjCard(p, big) {
		return '<article class="pj_card' + (big ? ' pj_big' : '') + '"><a href="#" data-soon>' +
			'<span class="pj_img"><img src="' + img(p.photo) + '" alt="" loading="lazy"><span class="badge dark">' + e(p.field) + '</span></span>' +
			'<span class="pj_body"><span class="pj_meta">' + e(p.client) + ' · ' + e(p.biz) + '</span>' +
			'<strong>' + e(p.tit) + '</strong><span class="pj_period">' + e(p.period) + '</span>' +
			'<span class="pj_metric"><small>' + e(p.metric[0]) + '</small><b>' + e(p.metric[1]) + '</b></span></span></a></article>';
	}
	function clientCell(c) {
		return '<li><img src="' + img('sian_4/client/' + c[0] + '.svg') + '" alt="' + e(c[1]) + '" loading="lazy"></li>';
	}

	/* ---------- 폼 검사 ---------- */
	var CHECKS = {
		email: [/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/, '이메일 형식이 맞지 않습니다. 예) name@company.co.kr'],
		tel: [/^0\d{1,2}-?\d{3,4}-?\d{4}$/, '전화번호 형식이 맞지 않습니다. 예) 031-123-4567'],
	};
	function labelOf(f) {
		if (f.getAttribute('data-label')) return f.getAttribute('data-label');
		var l = f.id && document.querySelector('label[for="' + f.id + '"]');
		if (l) return l.textContent.replace('필수', '').replace(/[*\s]+$/, '').trim();
		var lg = f.closest('fieldset') && f.closest('fieldset').querySelector('legend');
		return lg ? lg.textContent.replace('필수', '').trim() : '항목';
	}
	function errBox(f) {
		var id = (f.id || f.name) + '_err', box = document.getElementById(id);
		if (!box) {
			box = document.createElement('p');
			box.className = 'form_err';
			box.id = id;
			(f.closest('.pick_group, .designChk') || f).insertAdjacentElement('afterend', box);
		}
		return box;
	}
	function setError(f, msg) {
		var group = f.type === 'radio' ? App.qa('[name="' + f.name + '"]', f.form) : [f], bid = (f.id || f.name) + '_err';
		if (!msg) {
			var old = document.getElementById(bid);
			if (old) old.remove();
			group.forEach(function (x) { x.removeAttribute('aria-invalid'); x.removeAttribute('aria-describedby'); });
			return;
		}
		errBox(f).innerHTML = ic('circle-alert') + e(msg);
		group.forEach(function (x) { x.setAttribute('aria-invalid', 'true'); x.setAttribute('aria-describedby', bid); });
	}
	function checkField(f) {
		if (f.disabled || f.type === 'hidden' || f.type === 'submit') return '';
		var v = f.type === 'checkbox' || f.type === 'radio' ? null : f.value.trim(), name = labelOf(f);
		if (f.required) {
			if (f.type === 'checkbox' && !f.checked) return josa(name, '에/에') + ' 동의해 주세요.';
			if (f.type === 'radio' && !f.form.querySelector('[name="' + f.name + '"]:checked')) return josa(name, '을/를') + ' 골라 주세요.';
			if (v === '') return josa(name, '을/를') + ' 입력해 주세요.';
		}
		var rule = f.getAttribute('data-check');
		if (v && rule && CHECKS[rule] && !CHECKS[rule][0].test(v)) return CHECKS[rule][1];
		if (v && f.maxLength > 0 && v.length > f.maxLength) return f.maxLength + '자까지 입력할 수 있습니다.';
		return '';
	}
	function checkForm(form) {
		var first = null, seen = {};
		App.qa('input, select, textarea', form).forEach(function (f) {
			if (f.type === 'radio' && seen[f.name]) return;
			seen[f.name] = true;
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
			if (!f.matches('input, select, textarea') || f.type === 'checkbox' || f.type === 'radio') return;
			if (f.value.trim() === '' && !f.hasAttribute('aria-invalid')) return;
			var m = checkField(f);
			if (m) setError(f, m);
		});
		form.addEventListener('input', function (ev) { var f = ev.target; if (f.hasAttribute('aria-invalid') && !checkField(f)) setError(f, ''); });
		form.addEventListener('change', function (ev) { var f = ev.target; if (f.hasAttribute('aria-invalid')) setError(f, checkField(f)); });
	}

	/* ---------- 맨 위로 : 읽은 만큼 원 테두리 (모든 화면) ---------- */
	function initRead() {
		var btn = document.querySelector('.top_btn'), ticking = false;
		if (!btn) return;
		function set() {
			var max = document.documentElement.scrollHeight - innerHeight;
			btn.style.setProperty('--read', max > 0 ? Math.min(1, scrollY / max).toFixed(3) : 0);
			ticking = false;
		}
		addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(set); } }, { passive: true });
		set();
	}

	window.UI = {
		josa: josa, bizCol: bizCol, powerRow: powerRow, pjCard: pjCard, clientCell: clientCell,
		checkForm: checkForm, liveCheck: liveCheck, setError: setError
	};
	document.addEventListener('DOMContentLoaded', initRead);
})();
