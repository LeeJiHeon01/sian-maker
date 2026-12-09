/* equipmentDetail.js — 장비 상세(?id=): 정보 · 구성품 표 · 받는 날/수량 → 대여 신청 */
(function () {
  'use strict';
  const { esc, imgPath, pad } = Kit;
  const WEEK = ['일', '월', '화', '수', '목', '금', '토'];
  document.addEventListener('DOMContentLoaded', () => {
    const e = MOCK.equipment.find(x => String(x.id) === (App.getParam('id') || '1')) || MOCK.equipment[0];
    const root = document.querySelector('[data-eq]');
    const $ = s => root.querySelector(s);
    document.title = e.name + ' | 한결시민지원원';
    document.querySelector('[data-sub-tit]').textContent = e.name;
    const out = e.stock === 0;
    $('[data-cat]').innerHTML = '<span class="tag">' + esc(e.category) + '</span><span class="st ' + (out ? 'st_end">모두 대여 중' : (e.stock <= 1 ? 'st_few">' + e.stock + '대 남음' : 'st_ok">대여 가능')) + '</span>';
    $('[data-name]').textContent = e.name;
    $('[data-desc]').textContent = e.desc || '';
    $('[data-main]').src = imgPath(e.img); $('[data-main]').alt = e.name;
    $('[data-spec]').innerHTML = '<div><dt>모델</dt><dd>' + esc(e.model) + '</dd></div><div><dt>대여 단위</dt><dd>' + esc(e.unit) + '</dd></div>' +
      '<div><dt>보유 · 남은 수량</dt><dd class="txt_num">' + e.total + '대 중 ' + e.stock + '대</dd></div><div><dt>보증금</dt><dd>' + esc(e.deposit || '없음') + '</dd></div>';
    document.querySelector('[data-parts]').innerHTML = (e.parts || []).map(p => '<tr><th scope="row">' + esc(p[0]) + '</th><td>' + esc(p[1]) + '</td><td class="txt_num">' + p[2] + '</td></tr>').join('');
    root.setAttribute('aria-busy', 'false');

    const form = document.getElementById('eq-form');
    const from = document.getElementById('eq-from'), back = form.querySelector('[data-back]'), qtyOut = form.querySelector('[data-qty]');
    const days = parseInt(e.unit, 10) || 1;
    const today = new Date(); today.setHours(0, 0, 0, 0);
    let opts = '<option value="">받는 날을 고르세요</option>';
    for (let i = 1; i <= 14; i++) {
      const d = new Date(today); d.setDate(today.getDate() + i);
      if (d.getDay() === 0 || d.getDay() === 6) continue;
      opts += '<option value="' + i + '">' + (d.getMonth() + 1) + '월 ' + d.getDate() + '일 (' + WEEK[d.getDay()] + ')</option>';
    }
    from.innerHTML = opts;
    from.addEventListener('change', () => {
      if (!from.value) { back.textContent = '-'; return; }
      const d = new Date(today); d.setDate(today.getDate() + Number(from.value) + days - 1);
      while (d.getDay() === 0 || d.getDay() === 6) d.setDate(d.getDate() + 1);
      back.textContent = (d.getMonth() + 1) + '월 ' + d.getDate() + '일 (' + WEEK[d.getDay()] + ') 19시까지';
    });
    let qty = 1;
    const max = Math.max(1, Math.min(2, e.stock));
    const drawQty = () => {
      qtyOut.textContent = qty;
      form.querySelector('[data-q="-1"]').disabled = qty <= 1;
      form.querySelector('[data-q="1"]').disabled = qty >= max;
    };
    form.addEventListener('click', ev => { const b = ev.target.closest('[data-q]'); if (b) { qty = Math.min(max, Math.max(1, qty + Number(b.dataset.q))); drawQty(); } });
    drawQty();
    if (out) {
      [...form.elements].forEach(el => { el.disabled = true; });
      form.insertAdjacentHTML('beforeend', '<p class="frm_help">모두 대여 중입니다. 반납되면 다시 신청할 수 있어요.</p>');
    }
    form.addEventListener('submit', ev => {
      ev.preventDefault();
      if (!UI.checkForm(form)) return;
      UI.confirm(e.name + ' ' + qty + '대를 ' + from.options[from.selectedIndex].text + '에 받는 것으로 신청할까요?', '대여 신청').then(ok => {
        if (!ok) return;
        App.toast('대여 신청을 받았어요. 마이페이지 장비 예약 내역에서 확인하세요');
        form.querySelector('[type="submit"]').disabled = true;
        form.querySelector('[type="submit"]').textContent = '신청 완료';
      });
    });
  });
})();
