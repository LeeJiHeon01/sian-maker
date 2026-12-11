/* facilityDetail.js — 시설 상세(?id=): 사진 · 정보 · 설비 → 날짜/시간 고르기(UI.initSlotPicker) → 예약 신청으로 넘김 */
(function () {
  'use strict';
  const { esc, imgPath } = Kit;
  document.addEventListener('DOMContentLoaded', () => {
    const f = MOCK.facilities.find(x => String(x.id) === (App.getParam('id') || '1')) || MOCK.facilities[0];
    const root = document.querySelector('[data-fac]');
    const $ = s => root.querySelector(s);
    document.title = f.name + ' | 한결시민지원원';
    document.querySelector('[data-sub-tit]').textContent = f.name;
    const ST = { available: ['st_ok', '예약 가능'], few: ['st_few', '마감 임박'], closed: ['st_end', '예약 마감'] }[f.status];
    $('[data-cat]').innerHTML = '<span class="tag">' + esc(f.category) + '</span><span class="st ' + ST[0] + '">' + ST[1] + ' · ' + esc(f.statusText) + '</span>';
    $('[data-name]').textContent = f.name;
    $('[data-desc]').textContent = f.desc || '';
    $('[data-spec]').innerHTML = '<div><dt>위치</dt><dd>' + esc(f.location) + '</dd></div><div><dt>넓이 · 수용</dt><dd>' + esc(f.area || '-') + ' · 최대 ' + f.capacity + '명</dd></div>' +
      '<div><dt>운영 시간</dt><dd>' + esc(f.hours || '-') + '</dd></div>';
    $('[data-price]').innerHTML = f.price ? '<b class="txt_num">' + UI.won(f.price) + '</b><span>/ ' + (f.unit === 240 ? '4시간' : '1시간') + '</span>' : '<b>무료</b><span>회원이면 예약 없이 이용</span>';
    $('[data-amen]').innerHTML = (f.amenities || []).map(a => '<li>' + esc(a) + '</li>').join('');
    const photos = f.gallery || [f.img];
    const main = $('[data-main]');
    main.src = imgPath(photos[0]); main.alt = f.name + ' 사진 1';
    $('[data-thumbs]').innerHTML = photos.length > 1 ? photos.map((p, i) => '<button type="button" aria-pressed="' + (i === 0) + '" aria-label="' + (i + 1) + '번째 사진 보기" data-i="' + i + '"><img src="' + imgPath(p) + '" alt=""></button>').join('') : '';
    $('[data-thumbs]').addEventListener('click', e => {
      const b = e.target.closest('[data-i]');
      if (!b) return;
      const i = Number(b.dataset.i);
      main.src = imgPath(photos[i]); main.alt = f.name + ' 사진 ' + (i + 1);
      $('[data-thumbs]').querySelectorAll('button').forEach(x => x.setAttribute('aria-pressed', String(x === b)));
    });
    root.setAttribute('aria-busy', 'false');

    // 예약 고르기
    const pick = document.getElementById('pick');
    const go = pick.querySelector('[data-go-reserve]');
    const sum = s => pick.querySelector('[data-s-' + s + ']');
    sum('name').textContent = f.name;
    if (f.status === 'closed' || !f.price) {
      pick.querySelector('.pick_main').innerHTML = '<div class="empty_st"><p>' + (f.price ? '이 시설은 ' + esc(f.statusText) + '입니다. 다음 달 예약은 25일 10시에 열립니다.' : '열린 작업실은 예약 없이 이용합니다. 빈자리에 앉으면 돼요.') + '</p></div>';
      go.remove();
      return;
    }
    const lock = on => { go.setAttribute('aria-disabled', String(!on)); go.classList.toggle('is_off', !on); };
    lock(false);
    let state = null;
    UI.initSlotPicker(pick, f, s => {
      state = s;
      sum('date').textContent = s.date ? UI.dayLabel(s.date) : '-';
      sum('time').textContent = s.slots.length ? UI.slotText(s.slots, s.span) : '-';
      sum('fee').textContent = UI.won(f.price * s.slots.length);
      lock(s.slots.length > 0);
      if (s.slots.length) go.href = UI.url('facilityForm', { id: f.id, date: s.date, h: s.slots.join(',') });
    });
    go.addEventListener('click', e => {
      if (go.getAttribute('aria-disabled') === 'true') { e.preventDefault(); App.toast('날짜와 시간을 먼저 골라 주세요'); }
    });
  });
})();
