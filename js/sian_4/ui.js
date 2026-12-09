/* ==========================================================
   js/sian_4/ui.js — 시안 4(새봄창업타운) 재사용 화면 조각 (window.UI)
   메인 말고 다른 페이지(공간 안내, 입주 안내, 모임 목록 등)에서도 그대로 불러 쓴다.
   스타일은 css/sian_4/components.css 의 같은 이름 블록.

   UI.floorPanel(층)              사진 + 층 설명 카드  .fp
   UI.planCard(요금, 순서, 연약정여부, 월금액)   요금 카드 .plan  (버튼은 상담 창을 엶)
   UI.perkItem(혜택, 순서)        아이콘 혜택 .perk  (아이콘: UI.PERK_ICON)
   UI.eventCard(모임, 신청여부)   날짜 · 좌석 막대 카드 .ev
   UI.faqItem(질문, 순서) + UI.initAccordion(감싼요소)   높이가 부드럽게 열리는 FAQ .qa
   사이트 전체(헤더 · 푸터가 있는 모든 페이지)에서 자동 동작:
     - [data-open-consult] 버튼 → 입주 상담 창 (jsp/sian_4/include/consult-modal.jsp)
     - 푸터 소식 받기 폼 #news-form
   ========================================================== */
(function () {
  'use strict';
  const { imgPath, esc } = Kit;
  const won = n => n.toLocaleString('ko-KR');
  const W = ['일', '월', '화', '수', '목', '금', '토'];
  const PERK_ICON = {
    tool: '<path d="M14.5 3.5a5 5 0 00-6.1 6.4L3 15.3 7.7 20l5.4-5.4a5 5 0 006.4-6.1l-3.2 3.2-3.2-.8-.8-3.2z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>',
    coin: '<circle cx="12" cy="12" r="8.5" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M12 7v10M9.5 9.5c0-1.2 1.1-2 2.5-2s2.5.8 2.5 2-1.1 1.7-2.5 2-2.5.8-2.5 2 1.1 2 2.5 2 2.5-.8 2.5-2" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round"/>',
    scale: '<path d="M12 4v16M6 20h12M5 8h14M5 8l-3 6a3 3 0 006 0zM19 8l-3 6a3 3 0 006 0z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>',
    clock: '<circle cx="12" cy="12" r="8.5" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M12 7v5l3 2" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>',
    people: '<circle cx="9" cy="9" r="3.2" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="16.5" cy="10" r="2.6" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M3.5 19c.6-3 2.8-4.6 5.5-4.6s4.9 1.6 5.5 4.6M14.5 14.6c2.6-.4 4.9.8 5.5 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/>',
    box: '<path d="M3.5 7.5L12 3l8.5 4.5v9L12 21l-8.5-4.5z M3.5 7.5L12 12l8.5-4.5M12 12v9" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/>'
  };

  /* 사진 + 층 설명 카드 */
  function floorPanel(f) {
    return '<div class="fp_img"><img src="' + imgPath(f.img) + '" alt="' + esc(f.no + '층 ' + f.name) + ' 사진" loading="lazy" width="800" height="450"></div>' +
      '<p class="fp_no">' + f.no + 'F · ' + esc(f.name) + '</p>' +
      '<h3 class="fp_tit">' + esc(f.title) + '</h3>' +
      '<p class="fp_desc">' + esc(f.desc) + '</p>' +
      '<ul class="fp_rooms">' + f.rooms.map(r => '<li>' + esc(r) + '</li>').join('') + '</ul>';
  }

  /* 요금 카드 */
  function planCard(p, i, yearly, monthPrice) {
    return '<li data-reveal data-reveal-delay="' + i + '"><article class="plan' + (p.hot ? ' plan_hot' : '') + '">' +
      (p.hot ? '<span class="plan_tag">가장 많이 골라요</span>' : '') +
      '<h3 class="plan_name">' + esc(p.name) + '</h3><p class="plan_who">' + esc(p.who) + '</p>' +
      '<p class="plan_amt"><s class="plan_was">' + (yearly ? '월 ' + won(p.monthly) + '원' : '') + '</s><b data-price="' + p.id + '">' + won(monthPrice == null ? p.monthly : monthPrice) + '</b><span>원 / 월</span></p>' +
      '<ul class="plan_feat">' + p.features.map(f => '<li>' + esc(f) + '</li>').join('') + '</ul>' +
      '<button class="btn_lf" type="button" data-open-consult data-plan="' + esc(p.name) + '">' + esc(p.name) + ' 상담하기</button>' +
      '</article></li>';
  }

  /* 아이콘 혜택 */
  function perkItem(p, i) {
    return '<li class="perk" data-reveal data-reveal-delay="' + (i % 3) + '"><span class="perk_ic"><svg viewBox="0 0 24 24" aria-hidden="true">' + PERK_ICON[p.icon] + '</svg></span>' +
      '<h3 class="perk_tit">' + esc(p.title) + '</h3><p class="perk_desc">' + esc(p.desc) + '</p></li>';
  }

  /* 모임 카드 (날짜 · 남은 좌석 막대 · 신청 버튼) */
  function eventCard(ev, mine) {
    const taken = ev.taken + (mine ? 1 : 0);
    const left = Math.max(0, ev.seats - taken);
    const full = left === 0 && !mine;
    const cls = full ? ' ev_full' : (left <= 3 ? ' ev_few' : '');
    const d = new Date(ev.date + 'T00:00:00');
    return '<li><article class="ev' + cls + '">' +
      '<p class="ev_date"><b>' + d.getDate() + '</b><span>' + (d.getMonth() + 1) + '월 · ' + W[d.getDay()] + '</span></p>' +
      '<div><span class="ev_tag">' + esc(ev.tag) + '</span><h3 class="ev_tit">' + esc(ev.title) + '</h3><p class="ev_place">' + esc(ev.time) + ' · ' + esc(ev.place) + '</p></div>' +
      '<div class="ev_seat"><p class="ev_seats">' + (full ? '마감되었어요' : '남은 자리 <b>' + left + '</b> / ' + ev.seats) + '</p>' +
        '<div class="ev_bar" aria-hidden="true"><span data-fill="' + Math.round(taken / ev.seats * 100) + '"></span></div></div>' +
      '<button class="btn_lf ev_btn" type="button" data-join="' + ev.id + '" aria-pressed="' + mine + '"' + (full ? ' disabled' : '') + '>' + (mine ? '신청 완료' : (full ? '대기 마감' : '참가 신청')) + '</button>' +
      '</article></li>';
  }

  /* FAQ */
  function faqItem(f, i) {
    return '<div class="qa"><h3><button class="qa_q" type="button" aria-expanded="false" aria-controls="qa-' + i + '" id="qa-q-' + i + '">' + esc(f.q) + '</button></h3>' +
      '<div class="qa_a" id="qa-' + i + '" role="region" aria-labelledby="qa-q-' + i + '"><div><p>' + esc(f.a) + '</p></div></div></div>';
  }
  function initAccordion(box) {
    box.querySelectorAll('.qa_a').forEach(p => { p.inert = true; });
    box.addEventListener('click', e => {
      const q = e.target.closest('.qa_q');
      if (!q) return;
      const open = q.getAttribute('aria-expanded') !== 'true';
      q.setAttribute('aria-expanded', String(open));
      q.closest('.qa').classList.toggle('is_open', open);
      Kit.slidePanel(document.getElementById(q.getAttribute('aria-controls')), open);
    });
  }

  /* 입주 상담 창 (사이트 전체) */
  function initConsult() {
    const modal = document.getElementById('consult-modal');
    if (!modal) return;
    const form = document.getElementById('consult-form');
    const done = modal.querySelector('.cs_done');
    document.addEventListener('click', e => {
      const opener = e.target.closest('[data-open-consult]');
      if (!opener) return;
      e.preventDefault();
      if (document.querySelector('.nav.is_open')) document.querySelector('.hd_menu').click();
      form.hidden = false; done.hidden = true;
      form.querySelectorAll('.is_err').forEach(f => f.classList.remove('is_err'));
      form.querySelectorAll('.fld_err').forEach(p => { p.hidden = true; });
      if (opener.dataset.plan) { const r = form.querySelector('input[name="plan"][value="' + opener.dataset.plan + '"]'); if (r) r.checked = true; }
      App.openModal('consult-modal');
    });
    const rules = {
      company: v => v.trim() ? '' : '회사 또는 팀 이름을 입력해 주세요.',
      name: v => v.trim().length >= 2 ? '' : '담당자 이름을 2자 이상 입력해 주세요.',
      phone: v => /^01[016789]-?\d{3,4}-?\d{4}$/.test(v.trim()) ? '' : '휴대전화 번호를 010-0000-0000 형식으로 입력해 주세요.'
    };
    const setErr = (k, msg) => {
      const wrap = form.querySelector('[data-field="' + k + '"]');
      if (wrap) wrap.classList.toggle('is_err', !!msg);
      form.elements[k].setAttribute('aria-invalid', msg ? 'true' : 'false');
      const err = document.getElementById('c-' + k + '-err'); err.hidden = !msg; err.textContent = msg;
    };
    form.elements.phone.addEventListener('input', e => {
      const d = e.target.value.replace(/\D/g, '').slice(0, 11);
      e.target.value = d.length > 7 ? d.slice(0, 3) + '-' + d.slice(3, d.length - 4) + '-' + d.slice(-4) : d.length > 3 ? d.slice(0, 3) + '-' + d.slice(3) : d;
    });
    Object.keys(rules).forEach(k => form.elements[k].addEventListener('input', () => {
      if (form.elements[k].getAttribute('aria-invalid') === 'true' && !rules[k](form.elements[k].value)) setErr(k, '');
    }));
    form.elements.agree.addEventListener('change', () => { if (form.elements.agree.checked) setErr('agree', ''); });
    form.addEventListener('submit', e => {
      e.preventDefault();
      let first = null;
      Object.keys(rules).forEach(k => { const m = rules[k](form.elements[k].value); setErr(k, m); if (m && !first) first = form.elements[k]; });
      const agree = form.elements.agree.checked ? '' : '개인정보 수집 · 이용에 동의해 주세요.';
      setErr('agree', agree); if (agree && !first) first = form.elements.agree;
      if (first) { first.focus(); return; }
      const btn = form.querySelector('[type="submit"]');
      btn.disabled = true; btn.textContent = '보내는 중…';
      App.fakeFetch(true, 700).then(() => {
        btn.disabled = false; btn.textContent = '상담 신청하기';
        modal.querySelector('[data-done-text]').textContent = form.elements.company.value.trim() + ' · ' + form.querySelector('input[name="plan"]:checked').value + ' 상담 — 매니저가 1영업일 안에 연락드려요.';
        form.hidden = true; done.hidden = false; form.reset();
        done.querySelector('button').focus();
      });
    });
  }

  /* 푸터 소식 받기 (사이트 전체) */
  function initNews() {
    const f = document.getElementById('news-form');
    if (!f) return;
    f.addEventListener('submit', e => {
      e.preventDefault();
      const v = f.querySelector('input').value.trim();
      if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(v)) { App.toast('이메일 주소를 확인해 주세요'); f.querySelector('input').focus(); return; }
      App.toast('구독했어요. 오픈 소식을 보내 드릴게요');
      f.reset();
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    initConsult();
    initNews();
  });

  window.UI = { won, PERK_ICON, floorPanel, planCard, perkItem, eventCard, faqItem, initAccordion };
})();
