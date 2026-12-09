/* S-08 상담문의 — 구분(진단 · 양수 · 양도)에 따라 칸을 열고, ?type · ?no 미리 채움, 지도 눌러 가게 주소, 검사 → 접수 */
(function () {
  'use strict';
  document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('cs_form');
    const $ = s => form.querySelector(s);

    $('[data-buy-cates]').innerHTML = '<span class="designRadio"><input type="radio" id="bc_any" name="bcate" value="any" checked><label for="bc_any">업종 무관</label></span>' +
      MOCK.frCate.filter(c => c.key !== 'all').map(c => '<span class="designRadio"><input type="radio" id="bc_' + c.key + '" name="bcate" value="' + c.key + '"><label for="bc_' + c.key + '">' + c.name + '</label></span>').join('');

    const type = App.getParam('type');
    if (['diag', 'buy', 'sell'].indexOf(type) >= 0) $('#ct_' + type).checked = true;
    if (App.getParam('no')) $('#cs_no').value = App.getParam('no');

    const apply = () => {
      const t = form.querySelector('[name="ctype"]:checked').value;
      form.querySelectorAll('[data-for]').forEach(s => { s.hidden = s.dataset.for !== t; });
    };
    form.addEventListener('change', e => { if (e.target.name === 'ctype') apply(); });
    apply();

    UI.bindRegion($('#bw_sido'), $('#bw_gu'), null);
    const region = UI.bindRegion($('#sl_sido'), $('#sl_gu'), $('#sl_dong'));
    const mapBox = form.querySelector('[data-map]');
    const pinBox = mapBox.querySelector('[data-pins]');
    UI.initMap(mapBox, { max: 4, start: 1.4, cx: 52, cy: 58, onPick: (x, y) => {
      let best = null, bd = Infinity;
      Object.keys(MOCK.dongPos).forEach(d => { const p = MOCK.dongPos[d]; const dd = (p[0] - x) ** 2 + (p[1] - y) ** 2; if (dd < bd) { bd = dd; best = d; } });
      const gu = Object.keys(MOCK.region['대구광역시']).find(g => MOCK.region['대구광역시'][g].indexOf(best) >= 0);
      region.set('대구광역시', gu, best);
      pinBox.innerHTML = UI.pin(x.toFixed(1), y.toFixed(1), Kit.icon('bx-map-pin') + '여기', 'tabindex="-1" aria-hidden="true"', 'here');
      UI.placePins(pinBox);
      App.toast('가게 주소를 대구광역시 ' + gu + ' ' + best + '(으)로 골랐어요');
    } });

    /* 희망 권리금 '협의'면 금액 칸 잠금 */
    $('#sl_talk').addEventListener('change', e => { $('#sl_prem').disabled = e.target.checked; });

    const pb = form.querySelector('[data-policy]');
    pb.addEventListener('click', () => {
      const open = pb.getAttribute('aria-expanded') !== 'true';
      pb.setAttribute('aria-expanded', String(open));
      document.getElementById('cs_policy').hidden = !open;
    });

    UI.bindHelpers(form);
    UI.liveCheck(form);
    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(form)) return;
      const sell = form.querySelector('[name="ctype"]:checked').value === 'sell';
      const done = document.querySelector('[data-done]');
      done.querySelectorAll('[data-done-sell]').forEach(el => { el.hidden = !sell; });
      form.hidden = true;
      document.querySelector('.flow_list').hidden = true;
      document.querySelector('.form_req').hidden = true;
      done.hidden = false;
      done.focus();
      window.scrollTo({ top: 0 });
    });
  });
})();
