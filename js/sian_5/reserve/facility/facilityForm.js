/* facilityForm.js — 시설 예약 신청 3단계 (?id=&date=&h=9,10): 확인 → 신청 정보(UI.checkForm) → 완료 */
(function () {
  'use strict';
  const { esc, pad } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    const f = MOCK.facilities.find(x => String(x.id) === (App.getParam('id') || '1')) || MOCK.facilities[0];
    const date = App.getParam('date');
    const hours = (App.getParam('h') || '').split(',').filter(Boolean).map(Number);
    const span = f.unit === 240 ? 4 : 1;
    const steps = [...document.querySelectorAll('[data-steps] .step')];
    const panels = [...document.querySelectorAll('[data-step]')];
    document.querySelectorAll('[data-r-back]').forEach(a => { a.href = UI.url('facilityDetail', { id: f.id }) + '#pick'; });

    const timeText = hours.length ? UI.slotText(hours, span) : '-';
    const base = f.price * hours.length;
    const sumHTML = '<div><dt>시설</dt><dd>' + esc(f.name) + ' (' + esc(f.location) + ')</dd></div>' +
      '<div><dt>날짜</dt><dd>' + (date ? UI.dayLabel(date) : '고르지 않음') + '</dd></div>' +
      '<div><dt>시간</dt><dd class="txt_num">' + timeText + ' (' + hours.length * span + '시간)</dd></div>' +
      '<div><dt>예상 요금</dt><dd class="txt_num fw_bold">' + UI.won(base) + '</dd></div>';
    document.querySelector('[data-r-sum]').innerHTML = sumHTML;
    if (!date || !hours.length) {
      document.querySelector('[data-step="1"] [data-next]').disabled = true;
      document.querySelector('[data-r-sum]').insertAdjacentHTML('afterend', '<p class="note note_warn mt_16">날짜와 시간을 고르지 않았습니다. 시설 상세에서 먼저 골라 주세요.</p>');
    }

    function show(n) {
      panels.forEach((p, i) => { p.hidden = i !== n - 1; });
      steps.forEach((s, i) => {
        s.classList.toggle('is_done', i < n - 1);
        if (i === n - 1) s.setAttribute('aria-current', 'step'); else s.removeAttribute('aria-current');
      });
      const h = panels[n - 1].querySelector('h2');
      h.setAttribute('tabindex', '-1'); h.focus();
      window.scrollTo({ top: document.querySelector('[data-steps]').getBoundingClientRect().top + scrollY - 24, behavior: Kit.reduced ? 'auto' : 'smooth' });
    }
    document.querySelector('[data-next]').addEventListener('click', () => show(2));
    document.querySelector('[data-prev]').addEventListener('click', () => show(1));

    const form = document.getElementById('r-form');
    UI.liveCheck(form);
    const orgRow = form.querySelector('[data-org-row]');
    form.addEventListener('change', e => {
      if (e.target.name === 'rtype') orgRow.hidden = e.target.value !== 'org';
    });
    const people = document.getElementById('r-people');
    people.max = f.capacity;
    form.querySelector('[data-cap-help]').textContent = '최대 ' + f.capacity + '명까지 들어갈 수 있어요.';
    const dc = document.getElementById('r-dc'), feeOut = document.querySelector('[data-r-fee]');
    const fee = () => Math.round(base * (100 - Number(dc.value)) / 100);
    const showFee = () => { feeOut.textContent = UI.won(fee()); form.querySelector('[data-dc-file]').hidden = dc.value === '0'; };
    dc.addEventListener('change', showFee); showFee();
    const desc = document.getElementById('r-desc');
    desc.addEventListener('input', () => { form.querySelector('[data-len]').textContent = desc.value.length; });

    form.addEventListener('submit', e => {
      e.preventDefault();
      let ok = UI.checkForm(form);
      if (ok && Number(people.value) > f.capacity) {
        UI.setError(people, '이 시설은 최대 ' + f.capacity + '명까지 들어갑니다.'); people.focus(); ok = false;
      }
      if (!ok) return;
      const no = 'F' + date.slice(2, 4) + date.slice(5, 7) + '-' + pad(Math.floor(Math.random() * 900) + 100) ;
      document.querySelector('[data-r-done]').innerHTML = '<div><dt>신청 번호</dt><dd class="txt_num fw_bold">' + no + '</dd></div>' + sumHTML.replace(UI.won(base), UI.won(fee()));
      show(3);
    });
  });
})();
