/* ==========================================================
   js/common/core.js — 모든 시안 공통 동작 (window.App)
   - 헤더: GNB 드롭다운, 모바일 전체 메뉴, 스크롤 그림자, 현재 메뉴 표시
   - 등장 애니메이션 [data-reveal] → App.reveal(부모)로 나중에 그린 요소도 등록
   - 토스트 App.toast(), 모달 App.openModal()/closeModal(), "준비 중" 링크 [data-soon]
   - 관련기관 롤링 배너, 맨 위로 버튼, localStorage 안전 래퍼 App.store
   시안마다 다른 값은 tokens.css의 --bp-gnb(데스크톱 메뉴가 시작되는 너비)로만 받는다.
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
    let region = document.querySelector('.toast_box');
    if (!region) {
      region = document.createElement('div');
      region.className = 'toast_box';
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

  /* ---------- 열린 창 밖 막기 (포커스 가두기) ----------
     창(모달 · 전체 메뉴)이 열리면, 창과 남겨 둘 버튼(메뉴 열기/닫기 등)이 들어 있는 줄기만 남기고
     나머지 형제 요소에 inert를 건다 → Tab · 스크린리더가 창 밖(가려진 본문)으로 나가지 않는다. 닫으면 푼다. */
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
        if (keep.includes(ch) || ch.tagName === 'SCRIPT' || ch.classList.contains('toast_box')) return;
        if (onPath(ch)) walk(ch);
        else if (!ch.inert) { ch.inert = true; shut.push(ch); }
      });
    })(document.body);
  }
  const FOCUSABLE = 'a[href], button:not([disabled]), input:not([disabled]), select, textarea, [tabindex]:not([tabindex="-1"])';
  const firstFocusable = box => [...box.querySelectorAll(FOCUSABLE)].find(el => el.offsetParent !== null || el.getClientRects().length);

  /* ---------- 모달 ---------- */
  let lastFocus = null;
  function openModal(id) {
    const modal = document.getElementById(id);
    if (!modal) return;
    lastFocus = document.activeElement;
    modal.classList.add('is_open');
    isolate([modal]);
    const focusable = firstFocusable(modal);
    if (focusable) focusable.focus();
  }
  function closeModal(modal) {
    if (!modal) return;
    modal.classList.remove('is_open');
    release();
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

  /* 데스크톱 메뉴 시작 너비: tokens.css의 --bp-gnb (예: 861). 없으면 769 */
  const gnbBp = () => parseInt(getComputedStyle(document.documentElement).getPropertyValue('--bp-gnb'), 10) || 769;
  const isDesktop = () => window.matchMedia('(min-width: ' + gnbBp() + 'px)').matches;

  /* ---------- GNB 드롭다운 (클릭·호버·키보드) ---------- */
  function initGnb() {
    const items = document.querySelectorAll('.gnb_item');
    const setOpen = (item, open) => {
      item.classList.toggle('is_open', open);
      item.querySelector('.gnb_trg').setAttribute('aria-expanded', String(open));
    };
    const closeAll = except => items.forEach(i => { if (i !== except) setOpen(i, false); });

    items.forEach(item => {
      const trigger = item.querySelector('.gnb_trg');
      trigger.addEventListener('click', () => {
        const open = !item.classList.contains('is_open');
        closeAll(item);
        setOpen(item, open);
      });
      item.addEventListener('mouseenter', () => { if (isDesktop()) { closeAll(item); setOpen(item, true); } });
      item.addEventListener('mouseleave', () => { if (isDesktop()) setOpen(item, false); });
      item.addEventListener('focusout', e => { if (!item.contains(e.relatedTarget)) setOpen(item, false); });
    });

    document.addEventListener('keydown', e => {
      if (e.key !== 'Escape') return;
      const open = document.querySelector('.gnb_item.is_open');
      if (open) { setOpen(open, false); open.querySelector('.gnb_trg').focus(); }
    });
  }

  /* ---------- 모바일 전체 메뉴 ---------- */
  function initMobileMenu() {
    const menuBtn = document.querySelector('.hd_menu');
    const nav = document.querySelector('.nav');
    if (!menuBtn || !nav) return;
    const setOpen = open => {
      const was = nav.classList.contains('is_open');
      nav.classList.toggle('is_open', open);
      document.body.classList.toggle('nav_open', open);
      menuBtn.setAttribute('aria-expanded', String(open));
      menuBtn.setAttribute('aria-label', open ? '전체 메뉴 닫기' : '전체 메뉴 열기');
      if (open && !was) {
        // 메뉴와 메뉴 버튼만 남기고 나머지를 막은 뒤, 메뉴 안 첫 항목으로 포커스
        isolate([nav, menuBtn]);
        // 서랍이 나타나는 동안(visibility 전환)에는 포커스가 안 들어갈 수 있어 몇 번 다시 시도
        let tries = 0;
        const go = () => {
          const f = firstFocusable(nav);
          if (f) f.focus();
          if ((!f || document.activeElement !== f) && ++tries < 12) setTimeout(go, 50);
        };
        setTimeout(go, 30);
      } else if (!open && was) release();
    };
    // 같은 페이지 안 링크(#courses 등)로 이동하면 메뉴를 닫는다
    nav.addEventListener('click', e => {
      const a = e.target.closest('a[href^="#"]:not([data-soon])');
      if (!a) return;
      setOpen(false);
      const open = nav.querySelector('.gnb_item.is_open');
      if (open) { open.classList.remove('is_open'); open.querySelector('.gnb_trg').setAttribute('aria-expanded', 'false'); }
    });
    // data-sitemap 이 있으면 데스크톱에서도 전체 메뉴(사이트맵) 창으로 열림
    const sitemap = menuBtn.hasAttribute('data-sitemap');
    menuBtn.addEventListener('click', () => {
      if (isDesktop() && !sitemap) { toast('전체 메뉴(사이트맵) 화면은 준비 중이에요'); return; }
      setOpen(!nav.classList.contains('is_open'));
    });
    document.addEventListener('keydown', e => {
      if (e.key === 'Escape' && nav.classList.contains('is_open')) { setOpen(false); menuBtn.focus(); }
    });
    window.addEventListener('resize', () => { if (isDesktop() && !sitemap) setOpen(false); });
  }

  /* ---------- 관련기관 롤링 배너 ----------
     끝없이 이어지는 방식: 한 칸 밀고 나면 맨 앞 항목을 맨 뒤로 옮긴다 → 왼쪽 끝이 항상 항목 시작에 맞춰짐
     KWCAG: 정지 버튼 제공, 마우스·키보드 포커스가 있으면 멈춤 */
  function initOrgBanner() {
    const banner = document.querySelector('.org');
    if (!banner || banner.hasAttribute('data-org-static')) return;   // data-org-static: 움직이지 않는 로고 묶음
    const viewport = banner.querySelector('.org_vp');
    const track = banner.querySelector('.org_track');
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
      banner.classList.toggle('is_pause', paused);
      if (toggle) toggle.setAttribute('aria-label', paused ? '자동 넘김 시작' : '자동 넘김 정지');
    };

    const pb = banner.querySelector('[data-org="prev"]'), nb = banner.querySelector('[data-org="next"]');
    if (pb) pb.addEventListener('click', prev);
    if (nb) nb.addEventListener('click', next);
    if (toggle) toggle.addEventListener('click', () => setPaused(!paused));
    viewport.addEventListener('mouseenter', () => { hovering = true; });
    viewport.addEventListener('mouseleave', () => { hovering = false; });
    viewport.addEventListener('focusin', () => { hovering = true; });
    viewport.addEventListener('focusout', () => { hovering = false; });

    setPaused(paused);
    setInterval(() => { if (!paused && !hovering && !document.hidden) next(); }, 3000);
  }

  /* ---------- 스크롤 등장 애니메이션 ([data-reveal]) ----------
     나중에 JS로 그린 요소는 App.reveal(부모요소)로 다시 등록한다 */
  let revealObserver = null;
  function reveal(root) {
    const scope = root || document;
    const items = [...scope.querySelectorAll('[data-reveal]:not(.is_vis)')];
    if (!('IntersectionObserver' in window)) { items.forEach(el => el.classList.add('is_vis')); return; }
    if (!revealObserver) {
      revealObserver = new IntersectionObserver(entries => {
        entries.forEach(entry => {
          if (!entry.isIntersecting) return;
          entry.target.classList.add('is_vis');
          revealObserver.unobserve(entry.target);
        });
      }, { rootMargin: '0px 0px -8% 0px', threshold: 0.12 });
    }
    items.forEach(el => revealObserver.observe(el));
  }
  function initReveal() { reveal(document); }

  /* ---------- 헤더 스크롤 동작 (시안마다 다르게) ----------
     <header class="hd" data-hd="static|sticky|smart|shrink" [data-hd-prog]>
       static : 따라오지 않음 (CSS position: relative)
       sticky : 항상 위에 붙음, 스크롤하면 is_scrl (그림자 등)
       smart  : 내릴 땐 숨고(is_hide) 올릴 땐 다시 나옴
       shrink : 위에 붙은 채 스크롤하면 is_scrl 로 낮아짐 (CSS가 높이 조절)
       data-hd-prog : 읽은 만큼 --prog (0~1) 를 헤더에 넣어 줌 → 진행 막대 */
  function initHeader() {
    const header = document.querySelector('.hd');
    if (!header) return;
    const mode = header.dataset.hd || 'sticky';
    const prog = header.hasAttribute('data-hd-prog');
    let lastY = window.scrollY, ticking = false;
    const update = () => {
      const y = window.scrollY;
      header.classList.toggle('is_scrl', y > 8);
      if (mode === 'smart') {
        const busy = document.body.classList.contains('nav_open') || header.contains(document.activeElement) || header.querySelector('.gnb_item.is_open');
        if (y < 120 || y < lastY - 4 || busy) header.classList.remove('is_hide');
        else if (y > lastY + 4) header.classList.add('is_hide');
      }
      if (prog) {
        const max = document.documentElement.scrollHeight - window.innerHeight;
        header.style.setProperty('--prog', max > 0 ? Math.min(1, y / max).toFixed(4) : 0);
      }
      lastY = y; ticking = false;
    };
    window.addEventListener('scroll', () => {
      if (!ticking) { ticking = true; requestAnimationFrame(update); }
    }, { passive: true });
    header.addEventListener('focusin', () => header.classList.remove('is_hide'));
    update();
  }

  /* ---------- 맨 위로 버튼 ---------- */
  function initToTop() {
    const btn = document.querySelector('.to_top');
    if (!btn) return;
    let ticking = false;
    const update = () => { btn.classList.toggle('is_vis', window.scrollY > 600); ticking = false; };
    window.addEventListener('scroll', () => { if (!ticking) { ticking = true; requestAnimationFrame(update); } }, { passive: true });
    btn.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
      const skip = document.querySelector('.skip');
      if (skip) skip.focus({ preventScroll: true });
    });
    update();
  }

  document.addEventListener('DOMContentLoaded', () => {
    initReveal();
    initHeader();
    initToTop();

    /* 현재 페이지 내비 활성 표시 (data-page와 body[data-page] 비교) */
    const current = document.body.dataset.page;
    document.querySelectorAll('.nav a[data-page]').forEach(a => {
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
      if (e.key === 'Escape') closeModal(document.querySelector('.modal.is_open'));
    });
  });

  window.App = { store, toast, openModal, closeModal, getParam, fakeFetch, reveal, isDesktop };
})();
