/* 공통 도구 window.Kit : 글자 처리 · 아이콘 · 상태 강제 · 탭 · 높이 펼침 · 차례 등장 · 슬라이드. 상태는 속성으로만 바꾼다. */
(function () {
	'use strict';

	function esc(s) {
		return String(s == null ? '' : s).replace(/[&<>"']/g, function (c) {
			return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c];
		});
	}
	function pad(n) { return (n < 10 ? '0' : '') + n; }
	function formatDate(d, sep) {
		d = d instanceof Date ? d : new Date(d);
		sep = sep || '.';
		return d.getFullYear() + sep + pad(d.getMonth() + 1) + sep + pad(d.getDate());
	}
	function imgPath(p) { return (document.body.getAttribute('data-ctx') || '') + '/img/' + p; }
	function icon(name) {
		if (/^bx/.test(name)) return '<i class="bx ' + esc(name) + '" aria-hidden="true"></i>';
		return '<i class="icon-' + esc(name) + '" aria-hidden="true"></i>';
	}
	function forcedState() {
		var s = new URLSearchParams(location.search).get('state');
		return ['loading', 'empty', 'error'].indexOf(s) > -1 ? s : null;
	}
	function stateMessage(isError, text) {
		return '<div class="no_list" role="status">' + icon(isError ? 'circle-alert' : 'inbox') +
			'<p>' + esc(text) + '</p>' +
			(isError ? '<button type="button" class="btn btn-line-dark sm" data-retry>' + icon('refresh-cw') + '다시 시도</button>' : '') +
			'</div>';
	}

	/* 탭 : 화살표 키 · aria-selected · 패널 hidden, 표시 막대는 --tab_x · --tab_w (SKILL 8-6-3) */
	function initTabs(list, onChange) {
		if (!list) return;
		var tabs = Array.prototype.slice.call(list.querySelectorAll('[role="tab"]'));
		function place(tab) {
			list.style.setProperty('--tab_x', tab.offsetLeft + 'px');
			list.style.setProperty('--tab_w', tab.offsetWidth + 'px');
			list.style.setProperty('--tab_y', tab.offsetTop + 'px');
			list.style.setProperty('--tab_h', tab.offsetHeight + 'px');
		}
		function select(tab, focus) {
			tabs.forEach(function (t) {
				var on = t === tab;
				t.setAttribute('aria-selected', on ? 'true' : 'false');
				t.tabIndex = on ? 0 : -1;
				var p = document.getElementById(t.getAttribute('aria-controls'));
				if (!p) return;
				if (on) {
					p.setAttribute('data-state', 'closed');
					p.hidden = false;
					void p.offsetWidth;
					requestAnimationFrame(function () { p.setAttribute('data-state', 'open'); });
				} else {
					p.hidden = true;
					p.setAttribute('data-state', 'closed');
				}
			});
			place(tab);
			if (focus) tab.focus();
			if (onChange) onChange(tab);
		}
		tabs.forEach(function (t, i) {
			t.addEventListener('click', function () { select(t); });
			t.addEventListener('keydown', function (e) {
				var n = null;
				if (e.key === 'ArrowRight' || e.key === 'ArrowDown') n = tabs[(i + 1) % tabs.length];
				if (e.key === 'ArrowLeft' || e.key === 'ArrowUp') n = tabs[(i - 1 + tabs.length) % tabs.length];
				if (e.key === 'Home') n = tabs[0];
				if (e.key === 'End') n = tabs[tabs.length - 1];
				if (n) { e.preventDefault(); select(n, true); }
			});
		});
		var cur = tabs.filter(function (t) { return t.getAttribute('aria-selected') === 'true'; })[0] || tabs[0];
		place(cur);
		window.addEventListener('resize', function () {
			var c = tabs.filter(function (t) { return t.getAttribute('aria-selected') === 'true'; })[0];
			if (c) place(c);
		});
		if (document.fonts && document.fonts.ready) document.fonts.ready.then(function () {
			var c = tabs.filter(function (t) { return t.getAttribute('aria-selected') === 'true'; })[0] || cur;
			place(c);
		});
		return { select: select };
	}

	/* 높이 펼침 : 지금 높이 → 잰 높이 → height:auto, 닫힐 때도 같은 시간으로 접힌 뒤 hidden + inert */
	function slidePanel(panel, open) {
		if (!panel) return Promise.resolve();
		return new Promise(function (resolve) {
			var t = window.App ? App.token('--dur_base') : 200;
			if (window.App && App.reduceMotion.matches) t = 0;
			panel._slideId = (panel._slideId || 0) + 1;
			var id = panel._slideId;
			if (open) {
				panel.hidden = false;
				panel.inert = false;
				var from = panel.getBoundingClientRect().height;
				panel.style.height = 'auto';
				var to = panel.scrollHeight;
				panel.style.height = from + 'px';
				void panel.offsetHeight;
				panel.setAttribute('data-state', 'open');
				panel.style.height = to + 'px';
				setTimeout(function () { if (panel._slideId === id) panel.style.height = 'auto'; resolve(); }, t + 20);
			} else {
				panel.style.height = panel.scrollHeight + 'px';
				void panel.offsetHeight;
				panel.setAttribute('data-state', 'closed');
				panel.style.height = '0px';
				setTimeout(function () {
					if (panel._slideId === id) { panel.hidden = true; panel.inert = true; }
					resolve();
				}, t + 20);
			}
		});
	}

	/* 차례 등장 : 다시 그린 목록의 앞 6줄에 --i (SKILL 8-6-3) */
	function stagger(list) {
		if (!list) return;
		Array.prototype.forEach.call(list.children, function (li, i) { li.style.setProperty('--i', i < 6 ? i : 0); });
		list.setAttribute('data-state', 'closed');
		void list.offsetWidth;
		requestAnimationFrame(function () { list.setAttribute('data-state', 'open'); });
	}

	/* 슬라이드 (Swiper) : 번호 01 / 05, 이전 · 다음, 위치 표시, 자동 넘김이면 정지 버튼 aria-pressed */
	function initSliders(scope) {
		if (typeof window.Swiper !== 'function') return [];
		var out = [];
		Array.prototype.forEach.call((scope || document).querySelectorAll('[data-slider]'), function (wrap) {
			var el = wrap.querySelector('.swiper');
			var cur = wrap.querySelector('[data-slider-cur]');
			var total = wrap.querySelector('[data-slider-total]');
			var stop = wrap.querySelector('[data-slider-stop]');
			var pag = wrap.querySelector('[data-slider-pages]');
			var auto = wrap.hasAttribute('data-autoplay') && !(window.App && App.reduceMotion.matches);
			/* data-per="3" : 1024 이상 3장 · 640 이상 2장 · 그 아래 1장, 카드 사이는 감싼 요소의 column-gap */
			var per = Number(wrap.getAttribute('data-per') || 1);
			var gap = parseFloat(getComputedStyle(wrap).columnGap) || 0;
			var dot = pag && pag.hasAttribute('data-dot');
			var sw = new window.Swiper(el, {
				speed: window.App ? App.token('--dur_slow') * 1.4 : 450,
				loop: false,
				slidesPerView: 1,
				spaceBetween: per > 1 ? gap : 0,
				breakpoints: per > 1 ? { 640: { slidesPerView: Math.min(2, per), spaceBetween: gap }, 1024: { slidesPerView: per, spaceBetween: gap } } : undefined,
				autoHeight: wrap.hasAttribute('data-auto-height'),
				navigation: { prevEl: wrap.querySelector('[data-slider-prev]'), nextEl: wrap.querySelector('[data-slider-next]') },
				pagination: pag ? {
					el: pag, clickable: true, bulletElement: 'button',
					renderBullet: function (i, cls) {
						return '<button type="button" class="' + cls + '" aria-label="' + (i + 1) + '번째 보기">' + (dot ? '' : pad(i + 1)) + '</button>';
					}
				} : false,
				autoplay: auto ? { delay: 6000, disableOnInteraction: false } : false,
				a11y: { prevSlideMessage: '이전', nextSlideMessage: '다음', paginationBulletMessage: '{{index}}번째 보기' },
				on: {
					init: function (s) { if (total) total.textContent = pad(s.slides.length); if (cur) cur.textContent = pad(s.activeIndex + 1); },
					slideChange: function (s) { if (cur) cur.textContent = pad(s.activeIndex + 1); }
				}
			});
			if (stop && auto) {
				stop.addEventListener('click', function () {
					var p = stop.getAttribute('aria-pressed') === 'true';
					stop.setAttribute('aria-pressed', p ? 'false' : 'true');
					stop.setAttribute('aria-label', p ? '자동 넘김 멈춤' : '자동 넘김 다시 시작');
					p ? sw.autoplay.start() : sw.autoplay.stop();
				});
			} else if (stop) {
				stop.hidden = true;
			}
			out.push(sw);
		});
		return out;
	}

	window.Kit = {
		esc: esc, pad: pad, formatDate: formatDate, imgPath: imgPath, icon: icon,
		forcedState: forcedState, stateMessage: stateMessage,
		initTabs: initTabs, slidePanel: slidePanel, stagger: stagger, initSliders: initSliders
	};
})();
