/* ==========================================================
   js/sian_12/ui.js — 시안 12(온누리청년정책센터 · 초록 청년살이) 재사용 화면 조각 (window.UI)
   스타일은 css/sian_12/components.css 의 같은 이름 블록.

   UI.state(마감일)              { cls, text, left } 마감 · D-n · 접수 중
   UI.initHero(.hsl)             사진 슬라이드 (자동 넘김 + 정지 · 01 / 03 · 차오르는 선)
   UI.quickItem(항목)            자주 찾는 서비스 한 칸
   UI.spaceCard(공간)            청년공간 사진 카드 (슬라이드 한 칸)
   UI.orgCard(기관)              협력기관 로고 상자 (슬라이드 한 칸)
   UI.weekItem(프로그램)          이번 주 프로그램 한 줄
   UI.initDays(탭목록, 패널)      요일 탭 → 그날 프로그램 (UI.initWeekBox(감싼 요소)도 같음)
   UI.programLead(사업) · UI.programRow(사업)   지원사업 큰 카드 · 목록 한 줄
   UI.storyCard(소식) · UI.noticeItem(공지)
   UI.LISTS                      카드 슬라이드 설정 → Kit.initSliders(UI.LISTS)
   (자동 실행) 전체 메뉴 닫기 · 통합검색 · 관련 사이트 펼침
   ========================================================== */
(function () {
  'use strict';
  const { pad, esc, imgPath, reduced } = Kit;
  const DAY = 86400000;
  const ARW = '<span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span>';
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  const ST = { ok: '신청 가능', few: '마감 임박', end: '마감' };
  const parse = s => { const [y, m, d] = s.split('-').map(Number); return new Date(y, m - 1, d); };
  const base = () => parse(MOCK.today);
  const md = s => { const d = parse(s); return pad(d.getMonth() + 1) + '.' + pad(d.getDate()); };

  function state(end) {
    const left = Math.round((parse(end) - base()) / DAY);
    if (left < 0) return { cls: 'end', text: '마감', left };
    if (left <= 7) return { cls: 'hot', text: left === 0 ? 'D-day' : 'D-' + left, left };
    return { cls: 'open', text: '접수 중', left };
  }

  /* ---------- 사진 슬라이드 ---------- */
  function heroSlide(s, i) {
    return '<div class="swiper-slide"><div class="hsl_item">' +
      '<div class="hsl_txt"><p class="hsl_eye">' + esc(s.eye) + '</p>' +
        '<p class="hsl_tit"' + (i === 0 ? ' id="hsl-first"' : '') + '>' + esc(s.title).replace('\n', '<br>') + '</p>' +
        '<p class="hsl_desc">' + esc(s.desc) + '</p>' +
        '<a class="btn btn_pri" href="' + s.link + '">' + esc(s.btn) + ARW + '</a></div>' +
      '<div class="hsl_img"><img src="' + imgPath(s.img) + '" alt="" width="880" height="620"' + (i ? ' loading="lazy"' : '') + '></div>' +
    '</div></div>';
  }
  function initHero(box) {
    if (!box || !window.Swiper) return;
    const list = box.querySelector('[data-hero-list]');
    list.innerHTML = MOCK.slides.map(heroSlide).join('');
    const cur = box.querySelector('[data-hcur]'), tot = box.querySelector('[data-htot]');
    const toggle = box.querySelector('[data-htoggle]');
    tot.textContent = pad(MOCK.slides.length);
    const DELAY = 6000;
    box.style.setProperty('--hsl-delay', DELAY + 'ms');
    const sw = new Swiper(box.querySelector('.swiper'), {
      effect: 'fade', fadeEffect: { crossFade: true }, rewind: true, speed: reduced ? 0 : 700,
      autoplay: reduced ? false : { delay: DELAY, disableOnInteraction: false, pauseOnMouseEnter: false },
      keyboard: { enabled: true, onlyInViewport: true },
      a11y: { prevSlideMessage: '이전 소식', nextSlideMessage: '다음 소식', slideLabelMessage: '{{index}} / {{slidesLength}}' },
      on: {
        slideChange: s => {
          cur.textContent = pad(s.realIndex + 1);
          box.classList.remove('is_run'); void box.offsetWidth;
          if (!box.classList.contains('is_pause')) box.classList.add('is_run');
        }
      }
    });
    const setPaused = p => {
      box.classList.toggle('is_pause', p);
      box.classList.toggle('is_run', !p);
      toggle.setAttribute('aria-label', p ? '자동 넘김 시작' : '자동 넘김 정지');
      if (sw.autoplay) { if (p) sw.autoplay.stop(); else sw.autoplay.start(); }
    };
    toggle.addEventListener('click', () => setPaused(!box.classList.contains('is_pause')));
    box.querySelector('[data-hprev]').addEventListener('click', () => sw.slidePrev());
    box.querySelector('[data-hnext]').addEventListener('click', () => sw.slideNext());
    // 키보드 포커스가 슬라이드 안에 있으면 멈춤 (KWCAG)
    box.addEventListener('focusin', e => { if (!e.target.closest('.hsl_ctrl') && sw.autoplay) sw.autoplay.pause(); });
    box.addEventListener('focusout', () => { if (!box.classList.contains('is_pause') && sw.autoplay) sw.autoplay.resume(); });
    setPaused(reduced);
  }

  /* ---------- 조각 ---------- */
  function quickItem(q) {
    return '<li><a href="' + q.href + '"' + (q.href === '#' ? ' data-soon' : '') + '><b>' + esc(q.label) + '</b><span>' + esc(q.sub) + '</span></a></li>';
  }

  function spaceCard(s) {
    const left = s.left ? '오늘 ' + s.left + '타임 남음' : '오늘 예약 마감';
    return '<div class="swiper-slide"><article class="spc_card">' +
      '<div class="spc_img"><img src="' + imgPath(s.img) + '" alt="" width="640" height="440" loading="lazy">' +
        '<span class="spc_left' + (s.left ? '' : ' is_end') + '">' + left + '</span></div>' +
      '<div class="spc_body"><p class="spc_flr">' + esc(s.floor) + ' · ' + esc(s.cap) + '</p>' +
        '<h3 class="spc_tit"><a href="#" data-soon>' + esc(s.name) + '</a></h3>' +
        '<dl class="spc_dl"><div><dt>용도</dt><dd>' + esc(s.use) + '</dd></div><div><dt>운영</dt><dd class="txt_num">' + esc(s.hours) + '</dd></div></dl>' +
      '</div></article></div>';
  }

  function orgCard(o) {
    return '<div class="swiper-slide"><a class="org_card" href="#" data-soon><span class="org_mk mk_' + o.mark + '" aria-hidden="true"></span>' + esc(o.name) + '</a></div>';
  }

  function weekItem(e) {
    const act = e.st === 'end'
      ? '<span class="wk_end">신청 마감</span>'
      : '<a class="btn btn_sm ' + (e.st === 'few' ? 'btn_hot' : 'btn_inv') + '" href="#" data-soon aria-label="' + esc(e.title) + ' 신청">신청</a>';
    return '<li class="wk_item"><p class="wk_time txt_num">' + e.time + '</p>' +
      '<div class="wk_body"><p class="wk_tit">' + esc(e.title) + '</p>' +
        '<p class="wk_meta"><span>' + esc(e.place) + '</span><span>' + esc(e.host) + '</span></p></div>' +
      '<p class="wk_st st_' + e.st + '"><span>' + ST[e.st] + '</span><small class="txt_num">' + esc(e.seats) + '</small></p>' +
      '<div class="wk_act">' + act + '</div></li>';
  }

  function initDays(list, panel) {
    if (!list || !panel) return;
    const t = base();
    const days = [];
    for (let i = 0; i < 7; i++) { const d = new Date(t.getFullYear(), t.getMonth(), t.getDate() + i); days.push({ i, d }); }
    list.innerHTML = days.map(({ i, d }) => {
      const n = MOCK.week.filter(e => e.day === i).length;
      return '<button class="day" type="button" role="tab" id="day-' + i + '" aria-controls="week-panel" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + ' data-day="' + i + '">' +
        '<span class="day_w">' + (i === 0 ? '오늘' : WEEK[d.getDay()]) + '</span><b class="txt_num">' + d.getDate() + '</b>' +
        '<span class="day_n">' + (n ? n + '건' : '없음') + '</span></button>';
    }).join('');
    const btns = [...list.querySelectorAll('.day')];
    const render = i => {
      const items = MOCK.week.filter(e => e.day === i);
      panel.setAttribute('aria-labelledby', 'day-' + i);
      panel.innerHTML = items.length ? '<ul class="wk_list">' + items.map(weekItem).join('') + '</ul>'
        : '<div class="empty_st"><p>이날은 예정된 프로그램이 없습니다. 청년공간은 평소대로 운영합니다.</p></div>';
      panel.classList.remove('tab_in'); void panel.offsetWidth; panel.classList.add('tab_in');
    };
    const select = (b, focus) => {
      btns.forEach(x => { const on = x === b; x.setAttribute('aria-selected', String(on)); x.tabIndex = on ? 0 : -1; });
      if (focus) b.focus();
      render(Number(b.dataset.day));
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
    render(0);
  }

  // 탭 · 패널을 감싼 요소 하나로 부르기 (컴포넌트 모음 data-ui-init)
  const initWeekBox = box => initDays(box.querySelector('[role="tablist"]'), box.querySelector('[role="tabpanel"]'));

  function programLead(p) {
    const s = state(p.end);
    return '<article class="lead"><p class="lead_dd txt_num">' + s.text + '</p>' +
      '<p class="lead_fld">' + esc(p.field) + ' · ' + md(p.end) + ' 18:00 마감</p>' +
      '<h3 class="lead_tit"><a href="#" data-soon>' + esc(p.title) + '</a></h3>' +
      '<p class="lead_amt">' + esc(p.amount) + '</p>' +
      '<dl class="lead_dl"><div><dt>대상</dt><dd>' + esc(p.target) + '</dd></div><div><dt>선정</dt><dd class="txt_num">' + p.seats.toLocaleString('ko-KR') + '명</dd></div></dl>' +
      '<a class="btn btn_pri" href="#" data-soon>온라인 신청' + ARW + '</a></article>';
  }
  function programRow(p) {
    const s = state(p.end);
    return '<li class="prow"><a href="#" data-soon>' +
      '<span class="prow_fld">' + esc(p.field) + '</span>' +
      '<span class="prow_txt"><b>' + esc(p.title) + '</b><small>' + esc(p.amount) + ' · ' + esc(p.target) + '</small></span>' +
      '<span class="dd dd_' + s.cls + ' txt_num">' + s.text + '</span></a></li>';
  }

  function storyCard(s) {
    return '<li class="sto"><a href="#" data-soon><span class="sto_img"><img src="' + imgPath(s.img) + '" alt="" width="480" height="360" loading="lazy"></span>' +
      '<span class="sto_kind">' + esc(s.kind) + '</span><span class="sto_tit">' + esc(s.title) + '</span>' +
      '<span class="sto_date txt_num">' + Kit.formatDate(s.date) + '</span></a></li>';
  }
  function noticeItem(n) {
    return '<li class="ntc_item"><a href="#" data-soon>' + (n.pin ? '<span class="ntc_pin">중요</span>' : '') +
      '<span class="ntc_txt">' + esc(n.title) + '</span><span class="ntc_date txt_num">' + md(n.date) + '</span></a></li>';
  }

  const LISTS = {
    spaces: { render: spaceCard, empty: '오늘 운영하는 공간이 없습니다.', view: { 0: 1, 640: 2, 1025: 3 } },
    orgs: { render: orgCard, empty: '협력기관 정보를 준비 중입니다.', view: { 0: 2, 640: 3, 1025: 4 } }
  };

  /* ---------- 자동 실행 ---------- */
  document.addEventListener('DOMContentLoaded', () => {
    const menuBtn = document.querySelector('.hd_menu'), nav = document.querySelector('.nav');
    if (menuBtn && nav) {
      nav.addEventListener('click', e => {
        if (e.target === nav || e.target.closest('[data-nav-close]')) { menuBtn.click(); menuBtn.focus(); }
      });
    }
    document.querySelectorAll('[data-srch]').forEach(f => f.addEventListener('submit', e => {
      e.preventDefault();
      const q = f.querySelector('input').value.trim();
      App.toast(q ? '"' + q + '" 검색 결과 화면은 준비 중이에요' : '찾을 말을 입력해 주세요');
    }));
    // 관련 사이트 펼침 (위로 열림)
    const fbtn = document.querySelector('[data-fsite]');
    if (fbtn) {
      const pn = document.getElementById(fbtn.getAttribute('aria-controls'));
      pn.inert = true;
      const set = open => { fbtn.setAttribute('aria-expanded', String(open)); Kit.slidePanel(pn, open); };
      fbtn.addEventListener('click', () => set(fbtn.getAttribute('aria-expanded') !== 'true'));
      document.addEventListener('keydown', e => { if (e.key === 'Escape' && fbtn.getAttribute('aria-expanded') === 'true') { set(false); fbtn.focus(); } });
    }
  });

  window.UI = { state, initHero, quickItem, spaceCard, orgCard, weekItem, initDays, initWeekBox, programLead, programRow, storyCard, noticeItem, LISTS };
})();
