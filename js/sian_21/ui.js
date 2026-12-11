/* 시안 21 재사용 조각 window.UI : 그리는 함수(용도 고르기 · 계산 결과 · 사실 칸 · 제품 판 · 인증 줄 · 교체 단계 · 사례 · 첨부 · 관련기관) · 수량 계산 · 읽은 만큼 선 · 폼 검사 (모든 화면) */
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

	/* ---------- 수량 계산 (시안용 예시 기준) ---------- */
	function needCount(use, area) {
		var u = MOCK.uses[use];
		return Math.max(1, Math.ceil(area / u.base / 3));
	}

	/* ---------- 그리는 함수 ---------- */
	function useRadio(key, i) {
		return '<label class="calc_use"><input type="radio" name="use" value="' + key + '"' + (i === 0 ? ' checked' : '') + '><span>' + e(MOCK.uses[key].name) + '</span></label>';
	}
	function calcResult(use, area) {
		if (!area || area < 10) return '<p class="calc_warn">' + ic('circle-alert') + '바닥 면적을 10㎡ 이상으로 입력해 주세요.</p>';
		var n = needCount(use, area), extra = MOCK.uses[use].extra;
		return '<p class="calc_num"><span>3.3kg 분말 소화기</span><b class="txt_num">' + n + '</b><span>대 이상</span></p>' +
			(extra ? '<p class="calc_extra">' + e(extra) + '</p>' : '') +
			'<p class="calc_note">층마다 따로 셉니다. 실제 설치 수량은 관할 소방서 기준을 따릅니다.</p>' +
			'<a href="#" class="btn btn-primary sm" data-soon>이 수량으로 견적 받기' + ic('arrow-right') + '</a>';
	}
	function factItem(f) {
		return '<div><dt>' + e(f.label) + '</dt><dd><b class="txt_num">' + e(f.num) + '</b>' + e(f.unit) + '</dd></div>';
	}
	function prodPanel(p) {
		return '<div class="prod_wrap"><figure class="prod_img"><img src="' + img(p.photo) + '" alt="" loading="lazy"></figure><div class="prod_body"><h3>' + e(p.tit) + '</h3><p>' + e(p.exp) + '</p><dl class="prod_spec">' +
			p.spec.map(function (s) { return '<div><dt>' + e(s[0]) + '</dt><dd>' + e(s[1]) + '</dd></div>'; }).join('') +
			'</dl><a href="#" class="link_more" data-soon>제품 자세히' + ic('arrow-right') + '</a></div></div>';
	}
	function certRow(c) {
		var st = c.state === 'soon' ? '<span class="state soon">갱신 예정</span>' : '<span class="state ing">유효</span>';
		return '<tr><th scope="row">' + e(c.prod) + '</th><td class="txt_num">' + e(c.no) + '</td><td class="txt_num">' + e(c.until) + '까지</td><td>' + st + '</td></tr>';
	}
	function cycleItem(c, i) {
		return '<li><span class="cycle_num" aria-hidden="true">' + Kit.pad(i + 1) + '</span><div><p class="cycle_when">' + e(c.when) + '</p><h3>' + e(c.tit) + '</h3><p>' + e(c.exp) + '</p></div></li>';
	}
	function caseView(list) {
		var f = list[0];
		return '<a href="#" class="case_main" data-soon><img src="' + img(f.photo) + '" alt="" loading="lazy"><span class="case_txt"><strong>' + e(f.tit) + '</strong><span>' + e(f.meta) + '</span></span></a>' +
			'<ul class="case_list">' + list.slice(1).map(function (c) { return '<li><a href="#" data-soon><strong>' + e(c.tit) + '</strong><span>' + e(c.meta) + '</span></a></li>'; }).join('') + '</ul>';
	}
	function fileBtn(f) {
		return '<li><a href="#" class="file_btn" data-soon>' + ic('download') + '<span class="file_name">' + e(f.name) + '</span><span class="file_size">' + e(f.size) + '</span></a></li>';
	}
	function orgCell(o) {
		return '<li><a href="#" data-soon aria-label="' + e(o[1]) + ' (새 창)"><img src="' + img('sian_21/org/' + o[0] + '.svg') + '" alt="' + e(o[1]) + '"></a></li>';
	}

	/* ---------- 읽은 만큼 차오르는 선 (모든 화면) ---------- */
	function initRead() {
		var line = document.querySelector('.read_line'), ticking = false;
		if (!line) return;
		function set() {
			var max = document.documentElement.scrollHeight - innerHeight;
			line.style.setProperty('--read', max > 0 ? Math.min(1, scrollY / max).toFixed(3) : 0);
			ticking = false;
		}
		addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(set); } }, { passive: true });
		set();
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
		josa: josa, needCount: needCount, useRadio: useRadio, calcResult: calcResult, factItem: factItem, prodPanel: prodPanel,
		certRow: certRow, cycleItem: cycleItem, caseView: caseView, fileBtn: fileBtn, orgCell: orgCell, checkForm: checkForm, setError: setError
	};
	document.addEventListener('DOMContentLoaded', function () {
		initRead();
		var list = document.querySelector('[data-org-list]');
		if (list) list.innerHTML = MOCK.orgs.map(orgCell).join('');
	});
})();
