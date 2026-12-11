/* 공통 동작 window.App : 여닫기(show/hide) · 창 · 전체 메뉴 · 헤더 하위 메뉴 · 토스트 · 저장소 · 스크롤 상태. 상태는 속성으로만 바꾼다. */
(function () {
	'use strict';

	var root = document.documentElement;
	var reduce = window.matchMedia('(prefers-reduced-motion: reduce)');

	function q(sel, el) { return (el || document).querySelector(sel); }
	function qa(sel, el) { return Array.prototype.slice.call((el || document).querySelectorAll(sel)); }

	function msOf(v) {
		v = String(v || '').trim();
		if (!v) return 0;
		return v.indexOf('ms') > -1 ? parseFloat(v) : parseFloat(v) * 1000;
	}
	function token(name) { return msOf(getComputedStyle(root).getPropertyValue(name)); }
	function transitionTime(el) {
		var cs = getComputedStyle(el);
		var d = cs.transitionDuration.split(','), dl = cs.transitionDelay.split(','), max = 0;
		d.forEach(function (x, i) { max = Math.max(max, msOf(x) + msOf(dl[i] || dl[0])); });
		return max;
	}

	/* 여닫기 : hidden 없앰 → 한 프레임 뒤 data-state="open" / data-state="closed" → 움직임 끝 → hidden (SKILL 8-6-2) */
	function show(el) {
		return new Promise(function (resolve) {
			if (!el) return resolve();
			el._closeId = (el._closeId || 0) + 1;
			if (el.getAttribute('data-state') === 'open' && !el.hidden) return resolve();
			if (el.hidden) {
				el.setAttribute('data-state', 'closed');
				el.hidden = false;
				void el.offsetWidth;
			}
			requestAnimationFrame(function () {
				el.setAttribute('data-state', 'open');
				var t = transitionTime(el);
				setTimeout(resolve, t);
			});
		});
	}
	function hide(el) {
		return new Promise(function (resolve) {
			if (!el || el.hidden) return resolve();
			var id = (el._closeId = (el._closeId || 0) + 1);
			el.setAttribute('data-state', 'closed');
			var t = transitionTime(el);
			if (!t) { el.hidden = true; return resolve(); }
			var done = false;
			function finish(e) {
				if (e && e.target !== el) return;
				if (done) return;
				done = true;
				el.removeEventListener('transitionend', finish);
				if (el._closeId === id && el.getAttribute('data-state') === 'closed') el.hidden = true;
				resolve();
			}
			el.addEventListener('transitionend', finish);
			setTimeout(finish, t + 50);
		});
	}

	/* 포커스 가두기 : 창 밖 body 자식에 inert */
	var FOCUSABLE = 'a[href], button:not([disabled]), input:not([disabled]):not([type="hidden"]), select:not([disabled]), textarea:not([disabled]), [tabindex]:not([tabindex="-1"])';
	var layers = [];
	function lockOutside(el) {
		var keep = el;
		while (keep.parentElement && keep.parentElement !== document.body) keep = keep.parentElement;
		var touched = [];
		Array.prototype.forEach.call(document.body.children, function (c) {
			if (c === keep || c.id === 'toast_box' || c.tagName === 'SCRIPT' || c.inert) return;
			c.inert = true; touched.push(c);
		});
		return touched;
	}
	function focusFirst(el, tries) {
		var f = q('[data-autofocus]', el) || q(FOCUSABLE, el);
		if (f) f.focus({ preventScroll: true });
		if ((!f || document.activeElement !== f) && (tries || 0) < 5) {
			setTimeout(function () { focusFirst(el, (tries || 0) + 1); }, 60);
		}
	}
	function openLayer(el, opener) {
		if (!el) return;
		var touched = lockOutside(el);
		layers.push({ el: el, opener: opener || document.activeElement, touched: touched });
		document.body.setAttribute('data-lock', 'true');
		show(el);
		focusFirst(el);
	}
	function closeLayer(el) {
		var i = -1;
		layers.forEach(function (l, n) { if (l.el === el) i = n; });
		if (i < 0) return Promise.resolve();
		var l = layers.splice(i, 1)[0];
		l.touched.forEach(function (c) { c.inert = false; });
		if (!layers.length) document.body.removeAttribute('data-lock');
		if (el.id) qa('[aria-controls="' + el.id + '"][aria-expanded]').forEach(function (b) { b.setAttribute('aria-expanded', 'false'); });
		if (l.opener && l.opener.focus) l.opener.focus({ preventScroll: true });
		return hide(el);
	}
	function openModal(id, opener) {
		var el = typeof id === 'string' ? document.getElementById(id) : id;
		openLayer(el, opener);
		return el;
	}
	function closeModal(el) {
		while (el && !el.hasAttribute('data-layer')) el = el.parentElement;
		return closeLayer(el);
	}
	document.addEventListener('keydown', function (e) {
		if (e.key !== 'Tab' || !layers.length) return;
		var top = layers[layers.length - 1].el;
		var list = qa(FOCUSABLE, top).filter(function (x) { return x.offsetParent !== null || x === document.activeElement; });
		if (!list.length) return;
		var first = list[0], last = list[list.length - 1];
		if (e.shiftKey && (document.activeElement === first || !top.contains(document.activeElement))) { e.preventDefault(); last.focus(); }
		else if (!e.shiftKey && (document.activeElement === last || !top.contains(document.activeElement))) { e.preventDefault(); first.focus(); }
	});
	document.addEventListener('keydown', function (e) {
		if (e.key !== 'Escape' || !layers.length) return;
		var top = layers[layers.length - 1].el;
		var btn = top.id ? q('[aria-controls="' + top.id + '"][aria-expanded]') : null;
		if (btn) btn.setAttribute('aria-expanded', 'false');
		closeLayer(top);
	});
	document.addEventListener('click', function (e) {
		var c = e.target.closest('[data-close]');
		if (c) { closeModal(c); return; }
		var dim = e.target.closest('[data-layer]');
		if (dim && e.target === dim && dim.hasAttribute('data-dim-close')) closeModal(dim);
		var o = e.target.closest('[data-open]');
		if (o) { e.preventDefault(); openModal(o.getAttribute('data-open'), o); }
	});

	/* 전체 메뉴 */
	function initAllMenu() {
		var btn = q('[data-all-menu-btn]');
		var menu = btn && document.getElementById(btn.getAttribute('aria-controls'));
		if (!menu) return;
		btn.addEventListener('click', function () {
			btn.setAttribute('aria-expanded', 'true');
			openLayer(menu, btn);
		});
		qa('[data-all-menu-close]', menu).forEach(function (b) {
			b.addEventListener('click', function () {
				btn.setAttribute('aria-expanded', 'false');
				closeLayer(menu);
			});
		});
	}

	/* 헤더 하위 메뉴 : 마우스 · 키보드 · ESC. 하나만 열린다 */
	function initGnb() {
		var nav = q('[data-gnb]');
		if (!nav) return;
		var btns = qa('[data-gnb-btn]', nav), timer = null, current = null;
		function panelOf(b) { return document.getElementById(b.getAttribute('aria-controls')); }
		function open(b) {
			clearTimeout(timer);
			if (current === b) return;
			if (current) close(current);
			current = b;
			b.setAttribute('aria-expanded', 'true');
			nav.setAttribute('data-state', 'open');
			show(panelOf(b));
		}
		function close(b) {
			b.setAttribute('aria-expanded', 'false');
			hide(panelOf(b));
			if (current === b) { current = null; nav.removeAttribute('data-state'); }
		}
		btns.forEach(function (b) {
			var item = b.parentElement;
			b.addEventListener('click', function () { current === b ? close(b) : open(b); });
			item.addEventListener('mouseenter', function () { clearTimeout(timer); timer = setTimeout(function () { open(b); }, 80); });
			item.addEventListener('mouseleave', function () { clearTimeout(timer); timer = setTimeout(function () { if (current === b) close(b); }, 160); });
			item.addEventListener('focusout', function (e) { if (!item.contains(e.relatedTarget) && current === b) close(b); });
			item.addEventListener('keydown', function (e) {
				if (e.key === 'Escape' && current === b) { e.stopPropagation(); close(b); b.focus(); }
			});
		});
	}

	/* 현재 메뉴 표시 : body[data-page] 와 같은 data-menu 링크에 aria-current */
	function markCurrent() {
		var page = document.body.getAttribute('data-page');
		if (!page) return;
		qa('[data-menu="' + page + '"]').forEach(function (a) { a.setAttribute('aria-current', 'page'); });
	}

	/* 스크롤 방향 */
	function initScroll() {
		var last = window.scrollY, ticking = false;
		function update() {
			var y = window.scrollY;
			var st = y < 80 ? 'top' : (y > last + 4 ? 'down' : (y < last - 4 ? 'up' : root.getAttribute('data-scroll')));
			if (document.body.hasAttribute('data-lock')) st = root.getAttribute('data-scroll') || 'top';
			root.setAttribute('data-scroll', st || 'top');
			last = y; ticking = false;
		}
		window.addEventListener('scroll', function () { if (!ticking) { ticking = true; requestAnimationFrame(update); } }, { passive: true });
		update();
	}

	/* 스크롤 등장 : data-reveal → "shown" (한 번만) */
	function initReveal() {
		var els = qa('[data-reveal]');
		if (!('IntersectionObserver' in window)) { els.forEach(function (el) { el.setAttribute('data-reveal', 'shown'); }); return; }
		var io = new IntersectionObserver(function (list) {
			list.forEach(function (en) {
				if (en.isIntersecting) { en.target.setAttribute('data-reveal', 'shown'); io.unobserve(en.target); }
			});
		}, { rootMargin: '0px 0px -12% 0px' });
		els.forEach(function (el) { if (el.getAttribute('data-reveal') !== 'shown') io.observe(el); });
	}

	/* 토스트 */
	function toast(msg) {
		var box = document.getElementById('toast_box');
		if (!box) {
			box = document.createElement('div');
			box.id = 'toast_box';
			box.className = 'toast_box';
			box.setAttribute('role', 'status');
			box.setAttribute('aria-live', 'polite');
			document.body.appendChild(box);
		}
		var item = document.createElement('p');
		item.className = 'toast_item';
		item.hidden = true;
		item.textContent = msg;
		box.appendChild(item);
		show(item);
		setTimeout(function () { hide(item).then(function () { item.remove(); }); }, 2600);
	}

	/* 페이지 이동 : 이어지는 요소(view-transition-name) 처리 */
	function go(url) { window.location.href = url; }
	function initPageTransition() {
		document.addEventListener('click', function (e) {
			var a = e.target.closest('a[href]');
			if (!a || a.hasAttribute('data-soon')) return;
			var src = q('[data-vt]', a);
			if (src) {
				var name = src.getAttribute('data-vt');
				qa('[data-vt]').forEach(function (x) { x.style.removeProperty('view-transition-name'); });
				src.style.setProperty('view-transition-name', name);
				try { sessionStorage.setItem('vt_name', name); } catch (err) { /* 저장 불가 */ }
			}
		}, true);
		window.addEventListener('pagereveal', function () {
			var name = null;
			try { name = sessionStorage.getItem('vt_name'); sessionStorage.removeItem('vt_name'); } catch (err) { /* 저장 불가 */ }
			if (!name) return;
			var dst = q('[data-vt-target="' + name + '"]');
			if (dst) {
				dst.style.setProperty('view-transition-name', name);
				setTimeout(function () { dst.style.removeProperty('view-transition-name'); }, 1000);
			}
		});
		window.addEventListener('pageshow', function () {
			qa('[data-vt]').forEach(function (x) { x.style.removeProperty('view-transition-name'); });
		});
	}

	/* 준비 중 링크 */
	document.addEventListener('click', function (e) {
		var s = e.target.closest('a[data-soon], button[data-soon]');
		if (s) { e.preventDefault(); toast('준비 중이에요. 전체 시안에서 열립니다.'); }
	});
	document.addEventListener('submit', function (e) {
		if (e.target.hasAttribute('data-soon')) { e.preventDefault(); toast('준비 중이에요. 전체 시안에서 열립니다.'); }
	});

	var store = {
		get: function (k, d) { try { var v = localStorage.getItem(k); return v === null ? d : JSON.parse(v); } catch (e) { return d; } },
		set: function (k, v) { try { localStorage.setItem(k, JSON.stringify(v)); } catch (e) { /* 저장 불가 */ } }
	};
	function fakeFetch(data, ms) {
		return new Promise(function (res) { setTimeout(function () { res(data); }, ms || (300 + Math.random() * 500)); });
	}
	function getParam(n) { return new URLSearchParams(location.search).get(n); }

	window.App = {
		show: show, hide: hide, openModal: openModal, closeModal: closeModal, toast: toast, go: go,
		store: store, fakeFetch: fakeFetch, getParam: getParam, token: token, reduceMotion: reduce,
		q: q, qa: qa
	};

	document.addEventListener('DOMContentLoaded', function () {
		initGnb(); initAllMenu(); markCurrent(); initScroll(); initReveal(); initPageTransition();
	});
})();
