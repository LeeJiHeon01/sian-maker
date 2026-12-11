/* 시안 4 메인 : 비주얼 넘김(진행 막대 끝나면 다음 · 멈춤 · 마우스/포커스 때 쉼) · 사업영역 설명 높이 · 경쟁력 막대 · 목록 그리기 · 문의 폼 검사 · 접수 */
(function () {
	'use strict';
	var M = window.MOCK;
	function g(id) { return document.getElementById(id); }
	function fill(id, html) { var el = g(id); if (el) el.innerHTML = html; return el; }

	/* 비주얼 : 진행 막대 애니메이션이 끝나면 다음 사진. 멈춤 버튼 · 마우스 · 포커스 때는 CSS가 막대를 멈춘다 */
	function initVisual() {
		var box = g('visual'), slides = App.qa('.visual_slide', box), segs = App.qa('.visual_seg', box), stop = g('visual_stop'), cur = g('visual_cur'), now = 0;
		function go(i) {
			now = (i + slides.length) % slides.length;
			slides.forEach(function (s, k) { s.classList.toggle('on', k === now); k === now ? s.removeAttribute('aria-hidden') : s.setAttribute('aria-hidden', 'true'); });
			segs.forEach(function (b, k) {
				b.classList.remove('on');
				b.classList.toggle('done', k < now);
				k === now ? b.setAttribute('aria-current', 'true') : b.removeAttribute('aria-current');
			});
			void segs[now].offsetWidth;
			segs[now].classList.add('on');
			cur.textContent = Kit.pad(now + 1);
		}
		segs.forEach(function (b, k) {
			b.addEventListener('click', function () { go(k); });
			b.querySelector('.seg_bar span').addEventListener('animationend', function () { if (k === now) go(now + 1); });
		});
		function pause(on) {
			stop.setAttribute('aria-pressed', on ? 'true' : 'false');
			stop.setAttribute('aria-label', on ? '자동 넘김 다시 시작' : '자동 넘김 멈춤');
			stop.innerHTML = Kit.icon(on ? 'play' : 'pause');
			on ? box.setAttribute('data-paused', '') : box.removeAttribute('data-paused');
		}
		stop.addEventListener('click', function () { pause(stop.getAttribute('aria-pressed') !== 'true'); });
		if (App.reduceMotion && App.reduceMotion.matches) pause(true);
	}

	/* 사업영역 : 설명 덩어리 높이만큼 아래로 내려 두고, 올리거나 포커스하면 올라온다 (넓은 화면만) */
	function initBizMore() {
		var wide = matchMedia('(min-width: 1025px)');
		function set() {
			App.qa('.biz_col', g('biz_cols')).forEach(function (c) {
				var body = c.querySelector('.biz_body'), more = c.querySelector('.biz_more');
				body.style.setProperty('--more_h', wide.matches ? more.offsetHeight + 'px' : '0px');
			});
		}
		set();
		var t = null;
		addEventListener('resize', function () { clearTimeout(t); t = setTimeout(set, 150); });
		if (document.fonts && document.fonts.ready) document.fonts.ready.then(set);
	}

	/* 문의 폼 */
	function initContact() {
		var form = g('contact_form'), done = g('contact_done'), btn = form.querySelector('.btn_submit');
		fill('cf_interest', M.interests.map(function (t, i) {
			return '<label><input type="radio" name="interest" value="' + Kit.esc(t) + '" required data-label="관심 분야"' + (i ? '' : ' id="cf_interest_0"') + '><span>' + Kit.esc(t) + '</span></label>';
		}).join(''));
		UI.liveCheck(form);
		form.addEventListener('submit', function (ev) {
			ev.preventDefault();
			if (!UI.checkForm(form)) return;
			btn.disabled = true;
			btn.innerHTML = '보내는 중…';
			setTimeout(function () {
				var d = new Date();
				g('done_no').textContent = 'OW-' + String(d.getFullYear()).slice(2) + Kit.pad(d.getMonth() + 1) + '-' + String(1000 + Math.floor(Math.random() * 9000));
				App.hide(form).then(function () { return App.show(done); }).then(function () { done.focus(); });
				App.toast('문의가 접수되었습니다.');
			}, 600);
		});
		g('done_again').addEventListener('click', function () {
			form.reset();
			btn.disabled = false;
			btn.innerHTML = '문의 보내기' + Kit.icon('arrow-right');
			App.hide(done).then(function () { return App.show(form); }).then(function () { g('cf_company').focus(); });
		});
	}

	document.addEventListener('DOMContentLoaded', function () {
		initVisual();
		fill('biz_cols', M.biz.map(UI.bizCol).join(''));
		initBizMore();
		var power = fill('power_list', M.power.map(UI.powerRow).join(''));
		App.qa('[data-fill]', power).forEach(function (s) { s.style.setProperty('--fill', s.getAttribute('data-fill')); });
		fill('pj_board', UI.pjCard(M.projects[0], true) + '<div class="pj_side">' + M.projects.slice(1).map(function (p) { return UI.pjCard(p); }).join('') + '</div>');
		fill('client_list', M.clients.map(UI.clientCell).join(''));
		initContact();
	});
})();
