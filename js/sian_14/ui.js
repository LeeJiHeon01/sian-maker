/* ==========================================================
   js/sian_14/ui.js — 시안 14(한빛시 청년창업지원센터 · 청록 창업 계단) 재사용 화면 조각 (window.UI)
   스타일은 css/sian_14/components.css 의 같은 이름 블록.

   UI.state(공고)                 { cls, text, label, left } 접수 예정 · 접수 중 · 마감 임박 · 마감
   UI.nowCard(공고)               "지금 접수 중" 흰 카드 한 칸
   UI.tlItem(공고)                공고 타임라인 한 칸 (상태 원 + 카드)
   UI.initStage(감싼 요소)         계단 탭 → 단계별 추천 목록
   UI.courseCard(과정)            교육과정 사진 카드 (슬라이드 한 칸)
   UI.initSpace(감싼 요소)         펼쳐지는 공간 사진 칸
   UI.newsCard · UI.fileCard      소식 카드 · 자료 카드(첨부 버튼)
   UI.faqItem · UI.initFaq(목록)   자주 묻는 질문 아코디언
   UI.orgCard(기관) · UI.initOrgAuto(관련기관 구역)   로고 칸 + 3초 자동 넘김 · 정지
   UI.LISTS                       카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 전체 메뉴 닫기 · 전체 메뉴 첫 항목 펼침 · 통합검색 · 관련기관 자동 넘김
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, imgPath } = Kit;
  const DAY = 86400000;
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const base = () => parse(MOCK.today);
  const md = s => { const d = parse(s); return (d.getMonth() + 1) + '.' + pad(d.getDate()); };
  const ARW = '<span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span>';
  const DOWN = '<svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 3.5v8M5.5 8.5L9 12l3.5-3.5M4 15h10" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round" stroke-linejoin="round"/></svg>';
  const PLUS = '<svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 4v10M4 9h10" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>';

  /* 공고 상태: 시작 전 / 진행 / 7일 안 마감 / 마감 */
  const ST_LABEL = { soon: '접수 예정', open: '접수 중', hot: '마감 임박', end: '마감' };
  function state(p) {
    const t = base();
    const left = Math.round((parse(p.end) - t) / DAY);
    let cls = 'open';
    if (parse(p.start) > t) cls = 'soon';
    else if (left < 0) cls = 'end';
    else if (left <= 7) cls = 'hot';
    const text = cls === 'end' ? '마감' : cls === 'soon' ? md(p.start) + ' 시작' : left === 0 ? 'D-day' : 'D-' + left;
    return { cls, text, label: ST_LABEL[cls], left };
  }
  const ORDER = { hot: 0, open: 1, soon: 2, end: 3 };
  const sortPrograms = list => list.slice().sort((a, b) => {
    const sa = state(a), sb = state(b);
    return ORDER[sa.cls] - ORDER[sb.cls] || sa.left - sb.left;
  });

  /* 목록 하나 불러오기 (스켈레톤 → 지연 → 순서대로 나타남 / 빈 · 오류) */
  function load(el, items, render, skel, empty) {
    const run = () => {
      el.innerHTML = skel;
      el.setAttribute('aria-busy', 'true');
      el.classList.remove('is_ready', 'is_shown');
      if (Kit.forcedState === 'loading') return;
      App.fakeFetch(items, 400 + Math.random() * 300).then(list => {
        el.setAttribute('aria-busy', 'false');
        if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !list.length) {
          el.innerHTML = '<li class="st_li">' + Kit.stateMessage(Kit.forcedState === 'error', empty) + '</li>';
          return;
        }
        el.innerHTML = list.map(render).join('');
        el.classList.add('is_ready');
        requestAnimationFrame(() => requestAnimationFrame(() => el.classList.add('is_shown')));
      });
    };
    el.addEventListener('click', e => { if (e.target.closest('[data-retry]')) run(); });
    run();
  }

  /* ---------- 공고 ---------- */
  function nowCard(p) {
    const s = state(p);
    return '<li><a class="now_card" href="#biz">' +
      '<span class="now_top"><span class="now_fld">' + esc(p.field) + '</span><b class="dd dd_' + s.cls + ' txt_num">' + s.text + '</b></span>' +
      '<span class="now_tit">' + esc(p.title) + '</span>' +
      '<span class="now_amt">' + esc(p.amount) + '</span></a></li>';
  }
  function tlItem(p) {
    const s = state(p);
    return '<li class="tl_item st_' + s.cls + '">' +
      '<p class="tl_st"><span class="tl_dot" aria-hidden="true"></span>' + s.label + '</p>' +
      '<article class="tl_card">' +
        '<p class="tl_top"><span class="tl_fld">' + esc(p.field) + '</span><b class="dd dd_' + s.cls + ' txt_num">' + s.text + '</b></p>' +
        '<h3 class="tl_tit"><a href="#" data-soon>' + esc(p.title) + '</a></h3>' +
        '<dl class="tl_dl"><div><dt>지원</dt><dd>' + esc(p.amount) + '</dd></div><div><dt>대상</dt><dd>' + esc(p.target) + '</dd></div>' +
        '<div><dt>접수</dt><dd class="txt_num">' + md(p.start) + ' – ' + md(p.end) + '</dd></div></dl>' +
      '</article></li>';
  }

  /* ---------- 창업 단계 (계단 탭) ---------- */
  const REC = { biz: '지원사업', edu: '교육', spc: '공간', talk: '상담' };
  function stagePanel(st) {
    return '<div class="stg_info"><p class="stg_now"><span class="txt_num">STEP ' + st.step + '</span>' + esc(st.name) + '</p>' +
      '<p class="stg_desc">' + esc(st.desc) + '</p>' +
      '<a class="btn btn_pri" href="#" data-soon>이 단계 공고만 보기' + ARW + '</a></div>' +
      '<ul class="stg_recs">' + st.recs.map(r => '<li><a class="rec" href="#" data-soon>' +
        '<span class="rec_type t_' + r.type + '">' + REC[r.type] + '</span>' +
        '<span class="rec_txt"><b>' + esc(r.title) + '</b><small>' + esc(r.meta) + '</small></span>' + ARW + '</a></li>').join('') + '</ul>';
  }
  function initStage(box) {
    if (!box) return;
    const tabs = box.querySelector('[role="tablist"]'), panel = box.querySelector('[role="tabpanel"]');
    tabs.innerHTML = MOCK.stages.map((st, i) =>
      '<button class="stg_tab" type="button" role="tab" id="stg-' + st.key + '" aria-controls="' + panel.id + '" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-stg="' + i + '">' +
        '<span class="stg_no txt_num">STEP ' + st.step + '</span><b>' + esc(st.name) + '</b><small>' + esc(st.sub) + '</small></button>').join('');
    const btns = [...tabs.querySelectorAll('[role="tab"]')];
    const select = (b, focus) => {
      btns.forEach(x => { const on = x === b; x.setAttribute('aria-selected', String(on)); x.tabIndex = on ? 0 : -1; });
      if (focus) b.focus();
      const st = MOCK.stages[Number(b.dataset.stg)];
      panel.setAttribute('aria-labelledby', b.id);
      panel.innerHTML = stagePanel(st);
      panel.classList.remove('tab_in'); void panel.offsetWidth; panel.classList.add('tab_in');
    };
    btns.forEach((b, i) => {
      b.addEventListener('click', () => select(b));
      b.addEventListener('keydown', e => {
        const dir = { ArrowRight: 1, ArrowLeft: -1 }[e.key];
        if (e.key === 'Home') { e.preventDefault(); select(btns[0], true); }
        else if (e.key === 'End') { e.preventDefault(); select(btns[btns.length - 1], true); }
        else if (dir) { e.preventDefault(); select(btns[(i + dir + btns.length) % btns.length], true); }
      });
    });
    select(btns[0]);
  }

  /* ---------- 교육과정 사진 카드 ---------- */
  function courseCard(c) {
    const seat = c.left === 0 ? '<p class="crs_seat is_end">모집 마감</p>'
      : '<p class="crs_seat' + (c.left <= 5 ? ' is_few' : '') + '">남은 자리 <b class="txt_num">' + c.left + '석</b>' + (c.left <= 5 ? ' · 마감 임박' : '') + '</p>';
    return '<div class="swiper-slide"><article class="crs">' +
      '<div class="crs_img"><img src="' + imgPath(c.img) + '" alt="" width="560" height="420" loading="lazy">' +
        '<p class="crs_date"><b class="txt_num">' + esc(c.start) + '</b><span>개강</span></p></div>' +
      '<p class="crs_cat">' + esc(c.cat) + '</p>' +
      '<h3 class="crs_tit"><a href="#" data-soon>' + esc(c.title) + '</a></h3>' +
      '<p class="crs_meta">' + esc(c.period) + ' · ' + esc(c.place) + '</p>' + seat + '</article></div>';
  }

  /* ---------- 공간: 펼쳐지는 사진 칸 ---------- */
  function initSpace(box) {
    if (!box) return;
    box.innerHTML = MOCK.spaces.map((s, i) => {
      const open = i === 0;
      return '<div class="spc_item' + (open ? ' is_open' : '') + '">' +
        '<img class="spc_img" src="' + imgPath(s.img) + '" alt="" width="960" height="640" loading="lazy">' +
        '<h3 class="spc_h"><button class="spc_btn" type="button" id="spc-b' + s.id + '" aria-expanded="' + open + '" aria-controls="spc-p' + s.id + '">' +
          '<span class="spc_no txt_num">' + pad(i + 1) + '</span><span class="spc_name">' + esc(s.name) + '</span></button></h3>' +
        '<div class="spc_pn" id="spc-p' + s.id + '" role="region" aria-labelledby="spc-b' + s.id + '"' + (open ? '' : ' inert') + '>' +
          '<p class="spc_flr">' + esc(s.floor) + ' · ' + esc(s.cap) + ' · ' + esc(s.use) + '</p>' +
          '<dl class="spc_dl"><div><dt>운영</dt><dd>' + esc(s.hours) + '</dd></div><div><dt>빈 시간</dt><dd>' + esc(s.free) + '</dd></div></dl>' +
          '<a class="btn btn_inv" href="#" data-soon>' + esc(s.name) + ' 예약하기' + ARW + '</a>' +
        '</div></div>';
    }).join('');
    box.addEventListener('click', e => {
      const b = e.target.closest('.spc_btn');
      if (!b || b.getAttribute('aria-expanded') === 'true') return;
      box.querySelectorAll('.spc_item').forEach(item => {
        const btn = item.querySelector('.spc_btn'), pn = item.querySelector('.spc_pn');
        const on = btn === b;
        item.classList.toggle('is_open', on);
        btn.setAttribute('aria-expanded', String(on));
        pn.inert = !on;
      });
    });
  }

  /* ---------- 소식 ---------- */
  function newsCard(n) {
    return '<li class="nws"><a class="nws_a" href="#" data-soon><span class="nws_kind">' + esc(n.kind) + '</span>' +
      '<span class="nws_tit">' + esc(n.title) + '</span><span class="nws_date txt_num">' + Kit.formatDate(n.date) + '</span></a></li>';
  }
  function fileCard(f) {
    return '<li class="nws is_file"><a class="nws_a" href="#" data-soon><span class="nws_kind">' + esc(f.kind) + '</span>' +
      '<span class="nws_tit">' + esc(f.title) + '</span><span class="nws_date txt_num">' + Kit.formatDate(f.date) + '</span></a>' +
      '<a class="file" href="#" data-soon><span class="file_ic">' + DOWN + '</span><span class="file_name">' + esc(f.file) + '</span><span class="file_size txt_num">' + esc(f.size) + '</span></a></li>';
  }

  /* ---------- FAQ 아코디언 ---------- */
  function faqItem(f, i) {
    return '<li class="faq_item"><h3 class="faq_q"><button class="faq_btn" type="button" id="faq-b' + i + '" aria-expanded="false" aria-controls="faq-a' + i + '">' +
      '<span class="faq_mk" aria-hidden="true">Q</span><span class="faq_txt">' + esc(f.q) + '</span><span class="faq_ic">' + PLUS + '</span></button></h3>' +
      '<div class="faq_a" id="faq-a' + i + '" role="region" aria-labelledby="faq-b' + i + '" inert><p>' + esc(f.a) + '</p></div></li>';
  }
  function initFaq(list) {
    if (!list) return;
    list.addEventListener('click', e => {
      const b = e.target.closest('.faq_btn');
      if (!b) return;
      const open = b.getAttribute('aria-expanded') !== 'true';
      b.setAttribute('aria-expanded', String(open));
      Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
    });
  }

  /* ---------- 관련기관 ---------- */
  function orgCard(o) {
    return '<div class="swiper-slide"><a class="org_card" href="#" data-soon>' + esc(o.name) + '</a></div>';
  }
  function initOrgAuto(sec) {
    if (!sec) return;
    const rail = sec.querySelector('.slider'), btn = sec.querySelector('[data-org-toggle]');
    let paused = Kit.reduced, hover = false;
    const set = p => {
      paused = p;
      sec.classList.toggle('is_pause', p);
      btn.setAttribute('aria-pressed', String(p));
      btn.setAttribute('aria-label', p ? '자동 넘김 시작' : '자동 넘김 정지');
    };
    btn.addEventListener('click', () => set(!paused));
    ['mouseenter', 'focusin'].forEach(ev => rail.addEventListener(ev, () => { hover = true; }));
    ['mouseleave', 'focusout'].forEach(ev => rail.addEventListener(ev, () => { hover = false; }));
    setInterval(() => {
      const sw = rail._swiper;
      if (paused || hover || document.hidden || !sw) return;
      if (sw.isEnd) sw.slideTo(0); else sw.slideNext();
    }, 3000);
    set(paused);
  }

  const initTabBox = el => Kit.initTabs(el);   // 컴포넌트 모음 data-ui-init

  const LISTS = {
    courses: { render: courseCard, empty: '모집 중인 과정이 없습니다.', view: { 0: 1, 641: 2, 1281: 3 } },
    orgs: { render: orgCard, empty: '관련기관 정보를 준비 중입니다.', view: { 0: 2, 641: 3, 1025: 5 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); }
      });
      // 전체 메뉴(사이트맵)는 오른쪽에 하위 메뉴가 늘 보이게: 열 때 첫 메뉴를 펼치고, 마우스 · 포커스가 떠나도 마지막 메뉴를 남긴다
      const items = [...nav.querySelectorAll('.gnb_item')];
      const openItem = item => {
        items.forEach(i => { i.classList.toggle('is_open', i === item); i.querySelector('.gnb_trg').setAttribute('aria-expanded', String(i === item)); });
      };
      let last = items[0];
      items.forEach(item => {
        item.addEventListener('mouseenter', () => { last = item; });
        item.addEventListener('focusin', () => { last = item; });
        item.querySelector('.gnb_trg').addEventListener('click', () => { last = item; });
        ['mouseleave', 'focusout', 'click'].forEach(ev => item.addEventListener(ev, () => {
          setTimeout(() => { if (nav.classList.contains('is_open') && !nav.querySelector('.gnb_item.is_open')) openItem(last); }, 0);
        }));
      });
      menuBtn.addEventListener('click', () => {
        if (nav.classList.contains('is_open')) { last = items[0]; openItem(items[0]); }
      });
    }
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '찾을 말을 입력해 주세요');
    }));
    initOrgAuto(document.querySelector('.org'));
  });

  window.UI = { state, sortPrograms, load, nowCard, tlItem, initStage, courseCard, initSpace, newsCard, fileCard, faqItem, initFaq, orgCard, initOrgAuto, initTabBox, LISTS };
})();
