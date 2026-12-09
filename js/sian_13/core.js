/* 시안 13 전용 공통 동작 (window.App) — js/common/core.js 를 복사해 상태를 클래스 대신 속성으로 바꾼 판
   헤더 스크롤(html[data-scroll]) · 하위 메뉴(aria-expanded + data-state) · 서랍 메뉴 · 창(inert 포커스 가두기)
   토스트 · 등장(data-reveal="shown") · 준비 중(data-soon) · 맨 위로 · localStorage 래퍼 */
(function () {
  'use strict';

  const store = {
    get(key, fallback) {
      try {
        const raw = localStorage.getItem(key);
        return raw === null ? fallback : JSON.parse(raw);
      } catch (e) { return fallback; }
    },
    set(key, value) {
      try { localStorage.setItem(key, JSON.stringify(value)); } catch (e) { /* ignore */ }
    }
  };

  function toast(message, duration) {
    let region = document.querySelector('.toast_box');
    if (!region) {
      region = document.createElement('div');
      region.className = 'toast_box';
      region.setAttribute('role', 'status');
      region.setAttribute('aria-live', 'polite');
      document.body.appendChild(region);
    }
    const el = document.createElement('p');
    el.className = 'toast';
    el.textContent = message;
    region.appendChild(el);
    setTimeout(() => el.remove(), duration || 2400);
  }

  /* Focus trap: inert every branch of body except the ones holding kept elements */
  let shut = [];
  function release() {
    shut.forEach(el => { el.inert = false; });
    shut = [];
  }
  function isolate(keeps) {
    release();
    const keep = keeps.filter(Boolean);
    const onPath = n => keep.some(k => n.contains(k));
    (function walk(parent) {
      [...parent.children].forEach(ch => {
        if (keep.includes(ch) || ch.tagName === 'SCRIPT' || ch.matches('.toast_box')) return;
        if (onPath(ch)) walk(ch);
        else if (!ch.inert) { ch.inert = true; shut.push(ch); }
      });
    })(document.body);
  }
  const FOCUSABLE = 'a[href], button:not([disabled]), input:not([disabled]), select, textarea, [tabindex]:not([tabindex="-1"])';
  const firstFocusable = box => [...box.querySelectorAll(FOCUSABLE)].find(el => el.getClientRects().length);
  function focusInto(box) {
    let tries = 0;
    const go = () => {
      const f = firstFocusable(box);
      if (f) f.focus();
      if ((!f || document.activeElement !== f) && ++tries < 12) setTimeout(go, 50);
    };
    setTimeout(go, 30);
  }

  /* Dialogs: [data-state="open"] + inert outside. keeps = extra elements left usable (e.g. opener rail) */
  const stack = [];
  function openModal(id, keeps) {
    const modal = typeof id === 'string' ? document.getElementById(id) : id;
    if (!modal || modal.dataset.state === 'open') return;
    stack.push({ modal, back: document.activeElement, keeps: keeps || [] });
    modal.hidden = false;
    modal.dataset.state = 'open';
    isolate([modal].concat(keeps || []));
    focusInto(modal);
  }
  function closeModal(modal, noFocus) {
    const i = stack.findIndex(s => s.modal === modal);
    if (i < 0) return;
    const { back } = stack.splice(i, 1)[0];
    modal.dataset.state = 'closed';
    release();
    const top = stack[stack.length - 1];
    if (top) isolate([top.modal].concat(top.keeps));
    if (back && !noFocus) back.focus();
  }
  const topModal = () => (stack[stack.length - 1] || {}).modal;

  const getParam = name => new URLSearchParams(location.search).get(name);
  const fakeFetch = (data, delay) => new Promise(resolve => setTimeout(() => resolve(data), delay || 500));

  const gnbBp = () => parseInt(getComputedStyle(document.documentElement).getPropertyValue('--bp_gnb'), 10) || 1025;
  const isDesktop = () => window.matchMedia('(min-width: ' + gnbBp() + 'px)').matches;

  /* Sub menu: button[aria-expanded] inside .gnb_item, item gets data-state */
  function initGnb() {
    const items = [...document.querySelectorAll('.gnb_item')].filter(i => i.querySelector('button.gnb_link'));
    const setOpen = (item, open) => {
      item.dataset.state = open ? 'open' : 'closed';
      item.querySelector('button.gnb_link').setAttribute('aria-expanded', String(open));
    };
    const closeAll = except => items.forEach(i => { if (i !== except) setOpen(i, false); });
    items.forEach(item => {
      const btn = item.querySelector('button.gnb_link');
      btn.addEventListener('click', () => {
        const open = item.dataset.state !== 'open';
        closeAll(item);
        setOpen(item, open);
      });
      item.addEventListener('mouseenter', () => { if (isDesktop()) { closeAll(item); setOpen(item, true); } });
      item.addEventListener('mouseleave', () => { if (isDesktop()) setOpen(item, false); });
      item.addEventListener('focusout', e => { if (!item.contains(e.relatedTarget)) setOpen(item, false); });
    });
    document.addEventListener('keydown', e => {
      if (e.key !== 'Escape') return;
      const open = items.find(i => i.dataset.state === 'open');
      if (open) { setOpen(open, false); open.querySelector('button.gnb_link').focus(); }
    });
  }

  /* Drawer menu: .all_menu_btn[aria-controls] opens .all_menu, body[data-lock] shows dim */
  function initAllMenu() {
    const btn = document.querySelector('.all_menu_btn');
    const menu = btn && document.getElementById(btn.getAttribute('aria-controls'));
    if (!menu) return;
    const dim = document.querySelector('.all_dim');
    const setOpen = open => {
      btn.setAttribute('aria-expanded', String(open));
      document.body.dataset.lock = String(open);
      if (open) openModal(menu);
      else closeModal(menu);
    };
    btn.addEventListener('click', () => setOpen(menu.dataset.state !== 'open'));
    menu.querySelectorAll('[data-close-menu]').forEach(b => b.addEventListener('click', () => setOpen(false)));
    if (dim) dim.addEventListener('click', () => setOpen(false));
    document.addEventListener('keydown', e => {
      if (e.key === 'Escape' && menu.dataset.state === 'open') setOpen(false);
    });
    window.addEventListener('resize', () => { if (isDesktop() && menu.dataset.state === 'open') setOpen(false); });
  }

  /* Reveal on scroll: data-reveal → data-reveal="shown" */
  let revealObserver = null;
  function reveal(root) {
    const items = [...(root || document).querySelectorAll('[data-reveal]:not([data-reveal="shown"])')];
    if (!('IntersectionObserver' in window)) { items.forEach(el => { el.dataset.reveal = 'shown'; }); return; }
    if (!revealObserver) {
      revealObserver = new IntersectionObserver(entries => {
        entries.forEach(entry => {
          if (!entry.isIntersecting) return;
          entry.target.dataset.reveal = 'shown';
          revealObserver.unobserve(entry.target);
        });
      }, { rootMargin: '0px 0px -8% 0px', threshold: 0.1 });
    }
    items.forEach(el => revealObserver.observe(el));
  }

  /* Header scroll state on <html data-scroll="top|down|up"> */
  function initScroll() {
    const root = document.documentElement;
    let lastY = window.scrollY, ticking = false;
    const update = () => {
      const y = window.scrollY;
      root.dataset.scroll = y < 8 ? 'top' : (y > lastY ? 'down' : (y < lastY ? 'up' : root.dataset.scroll));
      lastY = y; ticking = false;
    };
    window.addEventListener('scroll', () => {
      if (!ticking) { ticking = true; requestAnimationFrame(update); }
    }, { passive: true });
    update();
  }

  function initTopBtn() {
    document.querySelectorAll('[data-top]').forEach(btn => btn.addEventListener('click', e => {
      e.preventDefault();
      window.scrollTo({ top: 0, behavior: window.matchMedia('(prefers-reduced-motion: reduce)').matches ? 'auto' : 'smooth' });
      const skip = document.querySelector('.skip_link');
      if (skip) skip.focus({ preventScroll: true });
    }));
  }

  document.addEventListener('DOMContentLoaded', () => {
    initScroll();
    reveal(document);
    initGnb();
    initAllMenu();
    initTopBtn();

    const current = document.body.dataset.page;
    document.querySelectorAll('[data-nav]').forEach(a => {
      if (a.dataset.nav === current) a.setAttribute('aria-current', 'page');
    });

    document.addEventListener('click', e => {
      const soon = e.target.closest('[data-soon]');
      if (soon) { e.preventDefault(); toast('준비 중인 화면이에요'); return; }
      const opener = e.target.closest('[data-modal-open]');
      if (opener) { e.preventDefault(); openModal(opener.dataset.modalOpen); }
      const closer = e.target.closest('[data-modal-close]');
      if (closer) closeModal(closer.closest('[data-state]'));
    });
    document.addEventListener('keydown', e => {
      const m = topModal();
      if (e.key === 'Escape' && m && !m.matches('.all_menu')) closeModal(m);
      /* Keep Tab inside the open dialog (wrap first ↔ last) */
      if (e.key !== 'Tab' || !m) return;
      const list = [...m.querySelectorAll(FOCUSABLE)].filter(el => el.getClientRects().length && !el.closest('[inert]'));
      if (!list.length) return;
      const first = list[0], last = list[list.length - 1];
      if (e.shiftKey && (document.activeElement === first || !m.contains(document.activeElement))) { e.preventDefault(); last.focus(); }
      else if (!e.shiftKey && (document.activeElement === last || !m.contains(document.activeElement))) { e.preventDefault(); first.focus(); }
    });
  });

  window.App = { store, toast, openModal, closeModal, getParam, fakeFetch, reveal, isDesktop };
})();
