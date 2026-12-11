/* js/sian_11/home.js — 시안 11 메인 조립: 맞춤 정책 찾기 · 이번 주 마감 · 분야별 표 · 지원사업 슬라이드 · 공간 현황 · 게시판 · 달력 */
(function () {
  'use strict';
  const { esc } = Kit;
  let cond = null;          // 맞춤 찾기 조건 (결과 보기를 누른 뒤에만 표에 적용)
  let tab = 'all';          // 분야 탭

  const policies = () => MOCK.policies.slice().sort((a, b) => UI.state(a.end).left - UI.state(b.end).left)
    .sort((a, b) => (UI.state(a.end).left < 0) - (UI.state(b.end).left < 0));

  /* ---------- 맞춤 정책 찾기 ---------- */
  function readForm(form) {
    return {
      age: Number(form.querySelector('#fnd-age').value) || 0,
      region: form.querySelector('#fnd-reg').value,
      fields: [...form.querySelectorAll('[data-fnd-fields] input:checked')].map(i => i.value)
    };
  }
  function initFinder() {
    const form = document.getElementById('fnd-form');
    const box = form.querySelector('[data-fnd-fields]');
    box.innerHTML = MOCK.fields.map(f =>
      '<label class="chk_chip"><input type="checkbox" value="' + f.id + '"><span>' + esc(f.name) + '</span></label>').join('');
    const cnt = form.querySelector('[data-fnd-cnt]');
    const update = () => { cnt.textContent = MOCK.policies.filter(p => UI.match(p, readForm(form))).length; };
    form.addEventListener('change', update);
    form.addEventListener('submit', e => {
      e.preventDefault();
      cond = readForm(form);
      showCond();
      renderTable();
      document.getElementById('fields').scrollIntoView({ behavior: Kit.reduced ? 'auto' : 'smooth' });
      document.getElementById('pol-panel').focus({ preventScroll: true });
    });
    update();
  }

  function showCond() {
    const el = document.querySelector('[data-cond]');
    if (!cond) { el.hidden = true; return; }
    const parts = [];
    if (cond.age) parts.push('만 ' + (cond.age - 3) + '–' + (cond.age + 2) + '세');
    parts.push(cond.region ? MOCK.regions.find(r => r.id === cond.region).name : '온누리시 전체');
    if (cond.fields.length) parts.push(cond.fields.map(UI.fieldName).join(' · '));
    el.innerHTML = '<span>맞춤 조건</span><b>' + esc(parts.join(' / ')) + '</b>' +
      '<button class="btn btn_sm btn_line" type="button" data-cond-reset>조건 지우기</button>';
    el.hidden = false;
  }

  /* ---------- 분야별 표 ---------- */
  function rows() {
    return policies().filter(p => (tab === 'all' || p.field === tab) && (!cond || UI.match(p, cond)));
  }
  function renderTable() {
    const body = document.querySelector('[data-pol]');
    const list = rows();
    body.innerHTML = list.length ? list.slice(0, 6).map(UI.policyRow).join('')
      : '<tr><td colspan="5">' + Kit.stateMessage(false, cond ? '조건에 맞는 정책이 이 분야에는 없습니다. 다른 분야를 눌러 보세요.' : '이 분야에 등록된 정책이 없습니다.') + '</td></tr>';
    const more = document.querySelector('[data-pol-more]');
    more.hidden = list.length <= 6;
    more.querySelector('b').textContent = list.length;
    // 탭 옆 개수도 조건에 맞춰 갱신
    document.querySelectorAll('.ftab').forEach(b => {
      const id = b.dataset.id;
      b.querySelector('[data-fcnt]').textContent = MOCK.policies.filter(p => (id === 'all' || p.field === id) && (!cond || UI.match(p, cond))).length;
    });
  }
  function initTable() {
    const tabs = [{ id: 'all', name: '전체', count: MOCK.policies.length }]
      .concat(MOCK.fields.map(f => ({ id: f.id, name: f.name, count: MOCK.policies.filter(p => p.field === f.id).length })));
    UI.initFieldTabs(document.querySelector('[data-pol-tabs]'), tabs, id => { tab = id; renderTable(); });
    const body = document.querySelector('[data-pol]');
    body.innerHTML = '<tr><td colspan="5"><div class="skel skel_row"></div></td></tr>'.repeat(4);
    if (Kit.forcedState === 'loading') return;
    App.fakeFetch(null, 500).then(() => {
      if (Kit.forcedState === 'error' || Kit.forcedState === 'empty') {
        body.innerHTML = '<tr><td colspan="5">' + Kit.stateMessage(Kit.forcedState === 'error', '등록된 정책이 없습니다.') + '</td></tr>';
        return;
      }
      renderTable();
    });
    document.addEventListener('click', e => {
      if (e.target.closest('[data-cond-reset]')) { cond = null; showCond(); renderTable(); document.getElementById('pol-panel').focus(); }
      if (e.target.closest('[data-pol] [data-retry]')) initTable();
    });
  }

  /* ---------- 이번 주 마감 ---------- */
  function initDue() {
    const list = document.querySelector('[data-due]');
    const today = MOCK.today.split('-').map(Number);
    const end = new Date(today[0], today[1] - 1, today[2] + 7);
    document.querySelector('[data-due-range]').textContent =
      Kit.pad(today[1]) + '.' + Kit.pad(today[2]) + ' – ' + Kit.pad(end.getMonth() + 1) + '.' + Kit.pad(end.getDate());
    const due = MOCK.policies.filter(p => { const l = UI.state(p.end).left; return l >= 0 && l <= 7; })
      .sort((a, b) => UI.state(a.end).left - UI.state(b.end).left).slice(0, 4);
    list.innerHTML = '<li><div class="skel skel_line"></div></li>'.repeat(3);
    App.fakeFetch(due, 400).then(items => {
      list.setAttribute('aria-busy', 'false');
      list.innerHTML = items.length ? items.map(UI.dueItem).join('') : '<li class="due_none">이번 주 마감되는 정책이 없습니다.</li>';
    });
  }

  /* ---------- 게시판 ---------- */
  function initBoard() {
    Kit.initTabs(document.querySelector('#board [role="tablist"]'));
    document.querySelectorAll('[data-board]').forEach(list => {
      const load = () => {
        list.innerHTML = '<li class="post"><div class="skel skel_line"></div></li>'.repeat(4);
        if (Kit.forcedState === 'loading') return;
        App.fakeFetch(MOCK[list.dataset.board] || [], 450).then(items => {
          list.setAttribute('aria-busy', 'false');
          if (Kit.forcedState === 'error' || Kit.forcedState === 'empty' || !items.length) {
            list.innerHTML = '<li>' + Kit.stateMessage(Kit.forcedState === 'error', '등록된 글이 없습니다.') + '</li>';
            return;
          }
          list.innerHTML = items.slice(0, 5).map(UI.postItem).join('');
        });
      };
      list.addEventListener('click', e => { if (e.target.closest('[data-retry]')) load(); });
      load();
    });
  }

  document.addEventListener('DOMContentLoaded', () => {
    initFinder();
    initDue();
    initTable();
    Kit.initSliders(UI.LISTS);
    UI.initSpaces(document.querySelector('[data-spc-head]'), document.querySelector('[data-spc]'));
    const d = MOCK.today.split('-');
    document.querySelector('[data-spc-day]').textContent = d[1] + '월 ' + Number(d[2]) + '일(월) 14:00';
    initBoard();
    UI.initCalendar(document.querySelector('[data-cal]'));
  });
})();
