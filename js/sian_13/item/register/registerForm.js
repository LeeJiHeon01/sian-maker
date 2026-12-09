/* S-07 매물 등록하기 — 매물 유형 · 매물 구분 · 거래종류에 따라 칸 보이기, 한글 금액 · 평→㎡, 지도 눌러 소재지 채우기, 검사 → 접수번호 */
(function () {
  'use strict';
  const { esc } = Kit;
  const TYPES = [{ key: 'fr', name: '프랜차이즈' }].concat(MOCK.reType.filter(t => t.key !== 'all'));
  const RES = ['apt', 'villa', 'officetel', 'oneroom', 'house'];
  const BLDG = ['shop', 'office', 'factory', 'house'];
  const APTISH = ['apt', 'villa', 'officetel', 'oneroom'];
  const sel = (id, label, opts) => ({ id, label, opts });
  const txt = (id, label) => ({ id, label });
  /* 매물 유형별 건물 · 매물 정보 (부동산만) */
  const BUILDING = {
    shop: [sel('b_use', '건축물용도', ['제1종 근린생활시설', '제2종 근린생활시설', '판매시설', '기타']), txt('b_name', '상가명'), sel('b_kind', '상가종류', ['일반상가', '복합상가', '단지내상가', '근린상가', '기타'])],
    office: [sel('b_use', '건축물용도', ['업무시설', '제2종 근린생활시설', '지식산업센터', '기타']), txt('b_name', '건물명'), sel('b_kind', '사무실 형태', ['일반 사무실', '지식산업센터', '오피스텔형', '공유 오피스'])],
    factory: [sel('b_use', '건축물용도', ['공장', '창고시설', '제2종 근린생활시설(제조업소)', '기타']), txt('b_h', '층고 (m)'), txt('b_kw', '전력 (kW)'), sel('b_lift', '화물 엘리베이터 · 호이스트', ['있음', '없음']), sel('b_truck', '대형 차량 진입', ['가능', '불가'])],
    land: [sel('b_jimok', '지목', ['대', '전', '답', '임야', '잡종지', '공장용지', '기타']), sel('b_road', '도로 접면', ['접함', '맹지']), sel('b_shape', '토지 형상', ['정형', '부정형'])],
    apt: [txt('b_name', '단지명'), txt('b_hh', '세대수 (세대)'), sel('b_heat', '난방 방식', ['개별난방', '중앙난방', '지역난방'])],
    villa: [txt('b_name', '건물명'), txt('b_hh', '세대수 (세대)'), sel('b_heat', '난방 방식', ['개별난방', '중앙난방'])],
    officetel: [txt('b_name', '건물명'), sel('b_use', '용도', ['주거용', '업무용']), sel('b_heat', '난방 방식', ['개별난방', '중앙난방', '지역난방'])],
    oneroom: [txt('b_name', '건물명'), sel('b_struct', '구조', ['오픈형', '분리형', '복층형']), sel('b_opt', '옵션', ['풀옵션', '일부 옵션', '없음'])],
    house: [sel('b_htype', '주택 종류', ['단독주택', '다가구주택', '전원주택', '상가주택']), sel('b_use', '건축물용도', ['단독주택', '다가구주택', '제1종 근린생활시설 + 주택']), txt('b_fam', '가구 수 (가구)')]
  };
  const DIRS = ['남향', '남동향', '남서향', '동향', '서향', '북향'];

  document.addEventListener('DOMContentLoaded', () => {
    const form = document.getElementById('reg_form');
    const $ = s => form.querySelector(s);

    $('[data-types]').innerHTML = TYPES.map((t, i) => '<span class="designRadio"><input type="radio" id="ty_' + t.key + '" name="type" value="' + t.key + '"' + (i === 0 ? ' checked' : '') + (i === 0 ? ' required data-label="매물 유형"' : '') + '><label for="ty_' + t.key + '">' + t.name + '</label></span>').join('');
    $('[data-cates]').innerHTML = MOCK.frCate.filter(c => ['all', 'new'].indexOf(c.key) < 0).map((c, i) =>
      '<span class="designRadio"><input type="radio" id="ct_' + c.key + '" name="cate" value="' + c.key + '"' + (i === 0 ? ' checked' : '') + '><label for="ct_' + c.key + '">' + c.name + '</label></span>').join('');
    $('#rg_brand').innerHTML = '<option value="">브랜드 선택</option>' + MOCK.brands.map(b => '<option>' + esc(b) + '</option>').join('');
    form.querySelectorAll('[data-dir]').forEach(s => { s.innerHTML = '<option value="">선택</option>' + DIRS.map(d => '<option>' + d + '</option>').join(''); });

    const val = n => (form.querySelector('[name="' + n + '"]:checked') || {}).value;
    function state() {
      const type = val('type'), fr = type === 'fr', div = val('div'), trade = fr ? (div === 'new' ? '월세' : '양도') : val('trade');
      return {
        fr, re: !fr, transfer: fr && div !== 'new', new: fr && div === 'new',
        sale: !fr && trade === '매매', lease: fr || trade !== '매매', monthly: fr || trade === '월세' || trade === '단기임대',
        res: RES.indexOf(type) >= 0, bldg: BLDG.indexOf(type) >= 0, shop: type === 'shop', notland: fr || type !== 'land', notapt: APTISH.indexOf(type) < 0,
        type, trade
      };
    }
    function apply() {
      const s = state();
      form.querySelectorAll('[data-show]').forEach(el => {
        el.hidden = !el.dataset.show.split(' ').every(k => s[k]);
      });
      form.querySelectorAll('[data-req-when]').forEach(f => { f.required = !!s[f.dataset.reqWhen]; });
      const t = TYPES.find(x => x.key === s.type);
      form.querySelector('[data-type-now]').textContent = t.name + (s.fr ? ' · ' + (s.new ? '신규 창업' : '양도 매물') : ' · ' + s.trade);
      form.querySelector('[data-type-now2]').textContent = t.name;
      form.querySelector('[data-trade-auto]').textContent = s.new ? '월세 (임대)' : '양도';
      form.querySelector('[data-lbl-dep]').textContent = s.transfer ? '기존 보증금' : '보증금';
      form.querySelector('[data-lbl-rent]').textContent = s.transfer ? '기존 월세 (임차료)' : '월세';
      form.querySelector('[data-lbl-prem]').textContent = s.fr ? (s.new ? '바닥 권리금 및 시설비용' : '권리금 및 시설비용') : '권리금';
      if (!s.re) { $('#rg_dong').value = ''; }
      drawBldg(s.type);
      premShow();
      showNow();
    }
    let bldgType = '';
    function drawBldg(type) {
      if (type === bldgType) return;
      bldgType = type;
      const list = BUILDING[type] || [];
      form.querySelector('[data-bldg]').innerHTML = list.map(f => '<div class="form_group"><label class="form_label" for="' + f.id + '">' + f.label + '</label>' +
        (f.opts ? '<select id="' + f.id + '"><option value="">선택</option>' + f.opts.map(o => '<option>' + o + '</option>').join('') + '</select>' : '<input id="' + f.id + '" type="text" maxlength="30">') + '</div>').join('');
    }
    /* 권리금 표시 미리 보기 */
    function premShow() {
      const out = form.querySelector('[data-prem-show]');
      if ($('#rg_noprem').checked && state().new) { out.textContent = '없음 (무권리)'; $('#rg_prem').disabled = true; return; }
      $('#rg_prem').disabled = false;
      out.textContent = $('#rg_talk').checked ? '협의' : (UI.won($('#rg_prem').value) || '-');
    }
    /* 고객 화면 노출: 프랜차이즈 시까지 · 부동산 동까지 */
    function showNow() {
      const s = state(), a = $('#rg_sido').value, b = $('#rg_gu').value, c = $('#rg_dong').value;
      let txt = a || '-';
      if (s.fr) txt = a === '경상북도' && b ? a + ' ' + b : a || '-';
      else txt = [a, b, c].filter(Boolean).join(' ') || '-';
      form.querySelector('[data-show-now]').textContent = txt;
    }

    form.addEventListener('change', e => {
      if (['type', 'div', 'trade'].indexOf(e.target.name) >= 0) apply();
      if (e.target.id === 'rg_talk' || e.target.id === 'rg_noprem') premShow();
      if (e.target.id === 'rg_solo') $('#rg_land').disabled = !e.target.checked;
    });
    $('#rg_prem').addEventListener('input', premShow);

    /* 소재지: 프랜차이즈는 경상북도일 때만 시 · 군 */
    const region = UI.bindRegion($('#rg_sido'), $('#rg_gu'), $('#rg_dong'), () => {
      if (state().fr && $('#rg_sido').value === '대구광역시') { $('#rg_gu').disabled = true; $('#rg_gu').value = ''; }
      showNow();
    });
    const mapBox = form.querySelector('[data-map]');
    const pinBox = mapBox.querySelector('[data-pins]');
    UI.initMap(mapBox, { max: 4, start: 1.4, cx: 52, cy: 58, onPick: (x, y) => {
      /* nearest dong to the clicked point */
      let best = null, bd = Infinity;
      Object.keys(MOCK.dongPos).forEach(d => { const p = MOCK.dongPos[d]; const dd = (p[0] - x) ** 2 + (p[1] - y) ** 2; if (dd < bd) { bd = dd; best = d; } });
      const gu = Object.keys(MOCK.region['대구광역시']).find(g => MOCK.region['대구광역시'][g].indexOf(best) >= 0);
      region.set('대구광역시', state().fr ? '' : gu, state().fr ? '' : best);
      pinBox.innerHTML = UI.pin(x.toFixed(1), y.toFixed(1), Kit.icon('bx-map-pin') + '여기', 'tabindex="-1" aria-hidden="true"', 'here');
      UI.placePins(pinBox);
      App.toast('소재지를 ' + (state().fr ? '대구광역시' : '대구광역시 ' + gu + ' ' + best) + '(으)로 채웠어요');
    } });

    /* 호실별 보증금 / 월세 */
    const units = form.querySelector('[data-units]');
    let un = 0;
    const addUnit = () => {
      un++;
      units.insertAdjacentHTML('beforeend', '<li class="form_group_in"><label class="sr_only" for="u_no' + un + '">호실 ' + un + '</label><input id="u_no' + un + '" type="text" maxlength="10" placeholder="호실">' +
        '<label class="sr_only" for="u_dep' + un + '">호실 ' + un + ' 보증금</label><input id="u_dep' + un + '" type="number" min="0" placeholder="보증금"><span class="input_unit">/</span>' +
        '<label class="sr_only" for="u_rent' + un + '">호실 ' + un + ' 월세</label><input id="u_rent' + un + '" type="number" min="0" placeholder="월세"><span class="input_unit">만원</span></li>');
    };
    addUnit();
    form.querySelector('[data-add-unit]').addEventListener('click', () => { addUnit(); units.lastElementChild.querySelector('input').focus(); });

    /* 사진: 고른 파일 이름 · 미리 보기 (첫 장 대표) */
    const file = $('#rg_photo');
    const slots = form.querySelector('[data-slots]');
    const drawSlots = files => {
      slots.innerHTML = Array.from({ length: 5 }, (_, i) => {
        const f = files[i];
        return '<li class="' + (f ? 'file_on' : '') + '">' + (f ? '<img src="' + URL.createObjectURL(f) + '" alt="' + esc(f.name) + '">' + (i === 0 ? '<span class="slot_main">대표</span>' : '') : '<span class="txt_num">' + (i + 1) + '</span>') + '</li>';
      }).join('');
    };
    drawSlots([]);
    file.addEventListener('change', () => {
      const fs = [...file.files];
      form.querySelector('[data-file-name]').textContent = fs.length ? fs.map(f => f.name).join(', ') : '선택한 사진 없음';
      drawSlots(fs);
    });

    /* 동의 내용 보기 */
    const pb = form.querySelector('[data-policy]');
    pb.addEventListener('click', () => {
      const open = pb.getAttribute('aria-expanded') !== 'true';
      pb.setAttribute('aria-expanded', String(open));
      document.getElementById('rg_policy').hidden = !open;
    });

    UI.bindHelpers(form);
    UI.liveCheck(form);
    apply();

    form.addEventListener('submit', e => {
      e.preventDefault();
      if (!UI.checkForm(form)) return;
      const d = new Date();
      const no = 'R-' + String(d.getFullYear()).slice(2) + Kit.pad(d.getMonth() + 1) + Kit.pad(d.getDate()) + '-0042';
      const tel = $('#rg_tel').value.replace(/\D/g, '');
      const done = document.querySelector('[data-done]');
      done.querySelector('[data-done-no]').textContent = no;
      done.querySelector('[data-done-tel]').textContent = tel.slice(0, 3) + '-****-' + tel.slice(-4);
      done.querySelector('[data-copy-no]').addEventListener('click', () => UI.copy(no, '접수번호를 복사했어요'));
      form.hidden = true;
      document.querySelector('.form_intro').hidden = true;
      done.hidden = false;
      done.focus();
      window.scrollTo({ top: 0 });
    });
  });
})();
