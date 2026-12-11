/* ==========================================================
   home.js — 메인 페이지 (시안 6 · 한결 AI 교육센터)
   1. 메인 비주얼 슬라이드 (페이드 · 자동 넘김 · 정지 버튼)
   2. 모집 중인 과정 슬라이드 + 수준 필터 + 찜(localStorage)
   3. 빠른 수강 신청 폼 (검증 · 접수 완료 상태 · 신청 내역 저장)
   4. 공지 목록 + FAQ 아코디언
   5. 교육 일정 달력
   6. 수료생 후기 슬라이드
   상태 확인용 쿼리: ?state=loading | empty | error
   ========================================================== */
(function () {
  'use strict';

  /* 공통 도구: js/common/kit.js (Kit) · 재사용 조각: js/sian_6/ui.js (UI) */
  const { reduced, forcedState, stateMessage, esc, formatDate } = Kit;
  const { KEY_SAVED, KEY_APPLIED, courseById, applications, appliedTo, fillSlider, showSkeleton, applyButton, courseCard, COURSE_SKELETON } = UI;

  /* ======================================================
     2. Courses
     ====================================================== */
  function initCourses() {
    const slider = document.getElementById('course-rail');
    if (!slider) return;
    const chips = [...document.querySelectorAll('[data-course-filter] .chip')];
    const savedOnly = document.querySelector('[data-saved-only]');
    const savedCount = document.querySelector('[data-saved-count]');
    let level = 'all';
    let loaded = null;

    const countSaved = () => { savedCount.textContent = '(' + App.store.get(KEY_SAVED, []).length + ')'; };

    function render() {
      const saved = App.store.get(KEY_SAVED, []);
      const items = loaded.filter(c => (level === 'all' || c.level === level) && (!savedOnly.checked || saved.includes(c.id)));
      fillSlider(slider, {
        items,
        render: courseCard,
        view: { 0: 1, 601: 2, 1025: 3 },
        empty: savedOnly.checked ? '찜한 과정이 없어요. 하트를 눌러 관심 과정을 모아 보세요.' : '이 수준에서 모집 중인 과정이 없습니다.'
      });
    }

    function load() {
      showSkeleton(slider, COURSE_SKELETON, 3);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.courses.filter(c => UI.courseState(c) === 'open'), 400 + Math.random() * 400).then(items => {
        slider.setAttribute('aria-busy', 'false');
        if (forcedState === 'error' || forcedState === 'empty') {
          fillSlider(slider, { items: [], state: forcedState, empty: '지금 모집 중인 과정이 없습니다. 다음 접수는 1월 초에 열려요.' });
          return;
        }
        loaded = items;
        chips.forEach(chip => {
          const lv = chip.dataset.level;
          chip.querySelector('[data-count]').textContent = items.filter(c => lv === 'all' || c.level === lv).length;
        });
        render();
      });
    }

    chips.forEach(chip => chip.addEventListener('click', () => {
      if (!loaded || chip.dataset.level === level) return;
      level = chip.dataset.level;
      chips.forEach(c => c.setAttribute('aria-pressed', String(c === chip)));
      render();
    }));
    savedOnly.addEventListener('change', () => { if (loaded) render(); });

    slider.addEventListener('click', e => {
      if (e.target.closest('[data-retry]')) { load(); return; }
      const save = e.target.closest('[data-save]');
      if (save) {
        const id = Number(save.dataset.save);
        const list = App.store.get(KEY_SAVED, []);
        const on = !list.includes(id);
        App.store.set(KEY_SAVED, on ? list.concat(id) : list.filter(x => x !== id));
        save.setAttribute('aria-pressed', String(on));
        save.classList.remove('is_pop'); void save.offsetWidth; if (on) save.classList.add('is_pop');
        App.toast(on ? '찜한 과정에 담았어요' : '찜을 해제했어요');
        countSaved();
        if (savedOnly.checked && !on) render();
        return;
      }
      const apply = e.target.closest('[data-apply-course]');
      if (apply) pickCourse(apply.dataset.applyCourse);
    });

    // 신청 완료 후 카드 버튼 갱신
    document.addEventListener('course:applied', e => {
      const btn = slider.querySelector('[data-apply-course="' + e.detail.id + '"]');
      if (btn) btn.outerHTML = applyButton(courseById(e.detail.id));
    });

    countSaved();
    load();
  }

  /* ======================================================
     3. Apply form
     ====================================================== */
  const form = () => document.querySelector('[data-apply-form]');

  function pickCourse(id) {
    const f = form();
    if (!f) return;
    const card = f.closest('.apc');
    if (!f.hidden) f.elements.course.value = String(id);
    else resetApply(card, id);
    setError(f, 'course', '');
    document.getElementById('apply').scrollIntoView({ behavior: reduced ? 'auto' : 'smooth' });
    setTimeout(() => f.elements.name.focus({ preventScroll: true }), reduced ? 0 : 600);
  }

  function setError(f, name, message) {
    const field = f.querySelector('[data-field="' + name + '"]');
    const err = field.querySelector('.fld_err');
    field.classList.toggle('is_err', !!message);
    err.hidden = !message;
    err.textContent = message;
    field.querySelectorAll('input, select').forEach(el => el.setAttribute('aria-invalid', String(!!message)));
  }

  const RULES = {
    course: f => {
      if (!f.elements.course.value) return '신청할 과정을 선택해 주세요.';
      if (appliedTo(f.elements.course.value)) return '이미 신청한 과정이에요. 신청 내역에서 확인할 수 있습니다.';
      return '';
    },
    name: f => /^[가-힣a-zA-Z\s]{2,20}$/.test(f.elements.name.value.trim()) ? '' : '이름을 2자 이상, 한글 또는 영문으로 입력해 주세요.',
    phone: f => /^01[016789]\d{7,8}$/.test(f.elements.phone.value.replace(/\D/g, '')) ? '' : '휴대전화 번호를 010-1234-5678 형식으로 입력해 주세요.',
    resident: f => f.querySelector('[name="resident"]:checked') ? '' : '거주 구분을 선택해 주세요.',
    agree: f => f.elements.agree.checked ? '' : '개인정보 수집 · 이용에 동의해야 신청할 수 있어요.'
  };

  function validate(f, only) {
    let firstBad = null;
    Object.keys(RULES).forEach(name => {
      if (only && only !== name) return;
      const msg = RULES[name](f);
      setError(f, name, msg);
      if (msg && !firstBad) firstBad = name;
    });
    return firstBad;
  }

  const formatPhone = v => {
    const d = v.replace(/\D/g, '').slice(0, 11);
    if (d.length < 4) return d;
    if (d.length < 8) return d.slice(0, 3) + '-' + d.slice(3);
    return d.slice(0, 3) + '-' + d.slice(3, d.length - 4) + '-' + d.slice(-4);
  };

  function resetApply(card, courseId) {
    const f = card.querySelector('[data-apply-form]');
    const done = card.querySelector('[data-apply-done]');
    f.reset();
    Object.keys(RULES).forEach(n => setError(f, n, ''));
    done.hidden = true;
    f.hidden = false;
    if (courseId) f.elements.course.value = String(courseId);
  }

  function showDone(card, app, course) {
    const done = card.querySelector('[data-apply-done]');
    const wait = app.waitNo > 0;
    done.querySelector('[data-done-title]').textContent = wait ? '대기 신청이 접수됐어요' : '신청이 접수됐어요';
    done.querySelector('[data-done-desc]').textContent = wait
      ? '지금 대기 ' + app.waitNo + '번째입니다. 자리가 나면 순서대로 문자로 알려드려요.'
      : '개강 5일 전까지 ' + app.phone + '(으)로 선정 안내 문자를 보내드립니다.';
    done.querySelector('[data-done-summary]').innerHTML =
      '<dt>과정</dt><dd>' + esc(course.title) + '</dd>' +
      '<dt>일정</dt><dd>' + course.period + ' (' + course.days + ') ' + course.time + '</dd>' +
      '<dt>신청자</dt><dd>' + esc(app.name) + ' · ' + esc(app.resident) + '</dd>' +
      '<dt>접수 번호</dt><dd>' + app.no + '</dd>';
    card.querySelector('[data-apply-form]').hidden = true;
    done.hidden = false;
    done.focus();
  }

  function initApply() {
    const f = form();
    if (!f) return;
    const card = f.closest('.apc');
    const select = f.elements.course;
    select.insertAdjacentHTML('beforeend', MOCK.courses.filter(c => UI.courseState(c) === 'open').map(c =>
      '<option value="' + c.id + '">' + esc(c.title) + (c.applied >= c.capacity ? ' (대기 접수)' : '') + '</option>').join(''));

    f.elements.phone.addEventListener('input', e => { e.target.value = formatPhone(e.target.value); });
    // Re-check a field as soon as it changes once it has shown an error
    f.addEventListener('change', e => {
      const field = e.target.closest('[data-field]');
      if (field && field.classList.contains('is_err')) validate(f, field.dataset.field);
    });
    f.addEventListener('focusout', e => {
      const field = e.target.closest('[data-field]');
      if (field && field.classList.contains('is_err')) validate(f, field.dataset.field);
    });

    f.addEventListener('submit', e => {
      e.preventDefault();
      const bad = validate(f);
      if (bad) {
        const target = f.querySelector('[data-field="' + bad + '"] input, [data-field="' + bad + '"] select');
        if (target) target.focus();
        return;
      }
      const btn = f.querySelector('.apf_sbm');
      btn.classList.add('is_load');
      btn.textContent = '제출 중…';
      const course = courseById(select.value);
      const list = applications();
      const app = {
        courseId: course.id,
        name: f.elements.name.value.trim(),
        phone: formatPhone(f.elements.phone.value),
        resident: f.querySelector('[name="resident"]:checked').value,
        waitNo: course.applied >= course.capacity ? 3 + list.filter(a => a.waitNo).length : 0,
        no: 'AI-2612-' + String(course.id).padStart(2, '0') + String(4100 + list.length * 7 + course.applied).slice(-4)
      };
      App.fakeFetch(app, 700).then(() => {
        App.store.set(KEY_APPLIED, list.concat(app));
        btn.classList.remove('is_load');
        btn.textContent = '신청서 제출';
        showDone(card, app, course);
        document.dispatchEvent(new CustomEvent('course:applied', { detail: { id: course.id } }));
      });
    });

    card.querySelector('[data-apply-again]').addEventListener('click', () => {
      resetApply(card);
      select.focus();
    });

    // 히어로의 "이 과정 신청하기"
    document.querySelectorAll('[data-pick]').forEach(a => a.addEventListener('click', e => {
      e.preventDefault();
      pickCourse(a.dataset.pick);
    }));
  }

  /* ======================================================
     4. Notices + FAQ
     ====================================================== */
  function loadNotices(list) {
    list.classList.remove('is_shown');
    list.setAttribute('aria-busy', 'true');
    list.innerHTML = '<li class="skel skel_ntc" aria-hidden="true"></li>'.repeat(5);
    if (forcedState === 'loading') return;
    App.fakeFetch(MOCK.notices, 350 + Math.random() * 300).then(items => {
      list.setAttribute('aria-busy', 'false');
      if (forcedState === 'error' || forcedState === 'empty' || !items.length) {
        list.innerHTML = '<li>' + stateMessage(forcedState === 'error', '등록된 공지사항이 없습니다.') + '</li>';
        return;
      }
      list.innerHTML = items.slice(0, 5).map(UI.noticeRow).join('');
      requestAnimationFrame(() => list.classList.add('is_shown'));
    });
  }

  function initBoard() {
    const list = document.querySelector('[data-board="notices"]');
    if (list) {
      list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) loadNotices(list); });
      loadNotices(list);
    }

    const faq = document.querySelector('[data-faq]');
    if (!faq) return;
    faq.innerHTML = MOCK.faqs.slice(0, 4).map(UI.faqItem).join('');
    UI.initAccordion(faq);
  }

  /* ======================================================
     6. Reviews
     ====================================================== */
  function initReviews() {
    const slider = document.getElementById('review-rail');
    if (!slider) return;
    const load = () => {
      showSkeleton(slider, '<div class="swiper-slide" aria-hidden="true"><div class="skel skel_rv"></div></div>', 2);
      if (forcedState === 'loading') return;
      App.fakeFetch(MOCK.reviews.slice(0, 6), 400 + Math.random() * 400).then(items => {
        slider.setAttribute('aria-busy', 'false');
        fillSlider(slider, {
          items: forcedState === 'error' || forcedState === 'empty' ? [] : items,
          state: forcedState === 'error' || forcedState === 'empty' ? forcedState : null,
          render: UI.reviewCard,
          view: { 0: 1, 601: 2 },
          empty: '아직 등록된 후기가 없습니다.'
        });
      });
    };
    slider.addEventListener('click', e => { if (e.target.closest('[data-retry]')) load(); });
    load();
  }

  /* ======================================================
     Init
     ====================================================== */
  document.addEventListener('DOMContentLoaded', () => {
    UI.initHeroSlider(document.querySelector('.hero'));
    UI.bindSliderControls();
    initCourses();
    initApply();
    initBoard();
    UI.initCalendar(document.querySelector('.cal'));
    initReviews();
  });
})();
