/* ==========================================================
   common.js — 모든 페이지 공통 동작
   - 현재 페이지 내비 활성 표시
   - 모바일 메뉴 토글
   - 토스트, 모달
   - "준비 중" 링크 처리
   - localStorage 안전 래퍼
   ========================================================== */
(function () {
  'use strict';

  /* ---------- localStorage (실패해도 화면은 동작) ---------- */
  const store = {
    get(key, fallback) {
      try {
        const raw = localStorage.getItem(key);
        return raw === null ? fallback : JSON.parse(raw);
      } catch (e) { return fallback; }
    },
    set(key, value) {
      try { localStorage.setItem(key, JSON.stringify(value)); } catch (e) { /* 무시 */ }
    }
  };

  /* ---------- 토스트 ---------- */
  function toast(message, duration) {
    let region = document.querySelector('.toast-region');
    if (!region) {
      region = document.createElement('div');
      region.className = 'toast-region';
      region.setAttribute('role', 'status');
      region.setAttribute('aria-live', 'polite');
      document.body.appendChild(region);
    }
    const el = document.createElement('div');
    el.className = 'toast';
    el.textContent = message;
    region.appendChild(el);
    setTimeout(() => el.remove(), duration || 2400);
  }

  /* ---------- 모달 ---------- */
  let lastFocus = null;
  function openModal(id) {
    const modal = document.getElementById(id);
    if (!modal) return;
    lastFocus = document.activeElement;
    modal.classList.add('is-open');
    const focusable = modal.querySelector('button, [href], input, select, textarea');
    if (focusable) focusable.focus();
  }
  function closeModal(modal) {
    if (!modal) return;
    modal.classList.remove('is-open');
    if (lastFocus) lastFocus.focus();
  }

  /* ---------- 쿼리스트링 ---------- */
  function getParam(name) {
    return new URLSearchParams(location.search).get(name);
  }

  /* ---------- 가짜 로딩 (mock 데이터용) ---------- */
  function fakeFetch(data, delay) {
    return new Promise(resolve => setTimeout(() => resolve(data), delay || 500));
  }

  const isDesktop = () => window.matchMedia('(min-width: 769px)').matches;

  /* ---------- GNB 드롭다운 (클릭·호버·키보드) ---------- */
  function initGnb() {
    const items = document.querySelectorAll('.gnb__item');
    const setOpen = (item, open) => {
      item.classList.toggle('is-open', open);
      item.querySelector('.gnb__trigger').setAttribute('aria-expanded', String(open));
    };
    const closeAll = except => items.forEach(i => { if (i !== except) setOpen(i, false); });

    items.forEach(item => {
      const trigger = item.querySelector('.gnb__trigger');
      trigger.addEventListener('click', () => {
        const open = !item.classList.contains('is-open');
        closeAll(item);
        setOpen(item, open);
      });
      item.addEventListener('mouseenter', () => { if (isDesktop()) { closeAll(item); setOpen(item, true); } });
      item.addEventListener('mouseleave', () => { if (isDesktop()) setOpen(item, false); });
      item.addEventListener('focusout', e => { if (!item.contains(e.relatedTarget)) setOpen(item, false); });
    });

    document.addEventListener('keydown', e => {
      if (e.key !== 'Escape') return;
      const open = document.querySelector('.gnb__item.is-open');
      if (open) { setOpen(open, false); open.querySelector('.gnb__trigger').focus(); }
    });
  }

  /* ---------- 모바일 전체 메뉴 ---------- */
  function initMobileMenu() {
    const menuBtn = document.querySelector('.site-header__menu');
    const nav = document.querySelector('.site-nav');
    if (!menuBtn || !nav) return;
    const setOpen = open => {
      nav.classList.toggle('is-open', open);
      document.body.classList.toggle('nav-open', open);
      menuBtn.setAttribute('aria-expanded', String(open));
      menuBtn.setAttribute('aria-label', open ? '전체 메뉴 닫기' : '전체 메뉴 열기');
    };
    menuBtn.addEventListener('click', () => {
      if (isDesktop()) { toast('전체 메뉴(사이트맵) 화면은 준비 중이에요'); return; }
      setOpen(!nav.classList.contains('is-open'));
    });
    document.addEventListener('keydown', e => {
      if (e.key === 'Escape' && nav.classList.contains('is-open')) { setOpen(false); menuBtn.focus(); }
    });
    window.addEventListener('resize', () => { if (isDesktop()) setOpen(false); });
    // In-page anchor (#courses 등)으로 이동하면 메뉴를 닫는다
    nav.addEventListener('click', e => {
      const a = e.target.closest('a[href^="#"]:not([data-soon])');
      if (!a) return;
      setOpen(false);
      const open = nav.querySelector('.gnb__item.is-open');
      if (open) { open.classList.remove('is-open'); open.querySelector('.gnb__trigger').setAttribute('aria-expanded', 'false'); }
    });
  }

  /* ---------- 관련기관 롤링 배너 ----------
     끝없이 이어지는 방식: 한 칸 밀고 나면 맨 앞 항목을 맨 뒤로 옮긴다 → 왼쪽 끝이 항상 항목 시작에 맞춰짐
     KWCAG: 정지 버튼 제공, 마우스·키보드 포커스가 있으면 멈춤 */
  function initOrgBanner() {
    const banner = document.querySelector('.org-banner');
    if (!banner) return;
    const viewport = banner.querySelector('.org-banner__viewport');
    const track = banner.querySelector('.org-banner__track');
    const toggle = banner.querySelector('[data-org="toggle"]');
    const reduced = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const DURATION = reduced ? 0 : 700;
    let paused = reduced;
    let hovering = false;
    let busy = false;

    const gap = () => parseFloat(getComputedStyle(track).columnGap) || 0;
    const overflowing = () => track.scrollWidth > viewport.clientWidth + 1;
    const setX = (x, animate) => {
      track.style.transition = animate && DURATION ? 'transform ' + DURATION + 'ms var(--ease-out)' : 'none';
      track.style.transform = 'translateX(' + x + 'px)';
    };
    const after = fn => DURATION ? setTimeout(fn, DURATION) : fn();

    function next() {
      if (busy || !overflowing()) return;
      busy = true;
      const first = track.firstElementChild;
      setX(-(first.offsetWidth + gap()), true);
      after(() => { track.appendChild(first); setX(0, false); busy = false; });
    }
    function prev() {
      if (busy || !overflowing()) return;
      busy = true;
      const last = track.lastElementChild;
      track.insertBefore(last, track.firstElementChild);
      setX(-(last.offsetWidth + gap()), false);
      void track.offsetWidth;
      setX(0, true);
      after(() => { busy = false; });
    }
    const setPaused = value => {
      paused = value;
      banner.classList.toggle('is-paused', paused);
      toggle.setAttribute('aria-label', paused ? '자동 넘김 시작' : '자동 넘김 정지');
    };

    banner.querySelector('[data-org="prev"]').addEventListener('click', prev);
    banner.querySelector('[data-org="next"]').addEventListener('click', next);
    toggle.addEventListener('click', () => setPaused(!paused));
    viewport.addEventListener('mouseenter', () => { hovering = true; });
    viewport.addEventListener('mouseleave', () => { hovering = false; });
    viewport.addEventListener('focusin', () => { hovering = true; });
    viewport.addEventListener('focusout', () => { hovering = false; });

    setPaused(paused);
    setInterval(() => { if (!paused && !hovering && !document.hidden) next(); }, 3000);
  }

  /* ---------- 스크롤 등장 애니메이션 ([data-reveal]) ---------- */
  function initReveal() {
    const items = document.querySelectorAll('[data-reveal]');
    if (!('IntersectionObserver' in window)) {
      items.forEach(el => el.classList.add('is-visible'));
      return;
    }
    const io = new IntersectionObserver(entries => {
      entries.forEach(entry => {
        if (!entry.isIntersecting) return;
        entry.target.classList.add('is-visible');
        io.unobserve(entry.target);
      });
    }, { rootMargin: '0px 0px -8% 0px', threshold: 0.12 });
    items.forEach(el => io.observe(el));
  }

  /* ---------- 스크롤하면 헤더에 그림자 ---------- */
  function initHeaderShadow() {
    const header = document.querySelector('.site-header');
    if (!header) return;
    let ticking = false;
    const update = () => {
      header.classList.toggle('is-scrolled', window.scrollY > 8);
      ticking = false;
    };
    window.addEventListener('scroll', () => {
      if (!ticking) { ticking = true; requestAnimationFrame(update); }
    }, { passive: true });
    update();
  }

  /* ---------- 맨 위로 버튼 ---------- */
  function initToTop() {
    const btn = document.querySelector('.to-top');
    if (!btn) return;
    let ticking = false;
    const update = () => { btn.classList.toggle('is-visible', window.scrollY > 600); ticking = false; };
    window.addEventListener('scroll', () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } }, { passive: true });
    btn.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
      const skip = document.querySelector('.skip-link');
      if (skip) skip.focus({ preventScroll: true });
    });
    update();
  }

  document.addEventListener('DOMContentLoaded', () => {
    initReveal();
    initHeaderShadow();
    initToTop();

    /* 현재 페이지 내비 활성 표시 (data-page와 body[data-page] 비교) */
    const current = document.body.dataset.page;
    document.querySelectorAll('.site-nav a[data-page]').forEach(a => {
      if (a.dataset.page === current) a.setAttribute('aria-current', 'page');
    });

    initGnb();
    initMobileMenu();
    initOrgBanner();

    /* 준비 중 링크: <a href="#" data-soon> */
    document.addEventListener('click', e => {
      const soon = e.target.closest('[data-soon]');
      if (soon) { e.preventDefault(); toast('준비 중인 화면이에요'); }

      const opener = e.target.closest('[data-modal-open]');
      if (opener) { e.preventDefault(); openModal(opener.dataset.modalOpen); }

      const closer = e.target.closest('[data-modal-close]');
      if (closer) closeModal(closer.closest('.modal'));

      if (e.target.classList && e.target.classList.contains('modal')) closeModal(e.target);
    });

    /* ESC로 모달 닫기 */
    document.addEventListener('keydown', e => {
      if (e.key === 'Escape') closeModal(document.querySelector('.modal.is-open'));
    });
  });

  window.App = { store, toast, openModal, closeModal, getParam, fakeFetch };
})();
