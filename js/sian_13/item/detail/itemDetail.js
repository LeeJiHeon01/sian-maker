/* S-05 매물 상세 — ?kind=fr|new|re 로 MOCK.detail 을 고르고, ?id= 가 목록의 다른 매물이면 제목 · 사진 · 가격만 그 매물로 바꿔 보인다 */
(function () {
  'use strict';
  const { esc, icon, imgPath } = Kit;
  const $ = s => document.querySelector(s);
  const STATUS = { deal: ['deal', '거래가능'], talk: ['talk', '협의중'], done: ['done', '계약완료'] };

  function pick() {
    const kind = ['fr', 'new', 're'].indexOf(App.getParam('kind')) >= 0 ? App.getParam('kind') : 'fr';
    const d = JSON.parse(JSON.stringify(MOCK.detail[kind]));
    const id = App.getParam('id');
    const it = id && id !== d.id && UI.allItems().find(i => i.id === id);
    if (it) {
      d.id = it.id; d.title = it.title; d.photos[0] = it.img;
      d.status = it.badges.indexOf('talk') >= 0 ? 'talk' : 'deal';
      d.urgent = it.badges.indexOf('urgent') >= 0;
      if (kind === 're') {
        d.cls = ['부동산', it.type, it.trade, it.area];
        d.key[0][1] = it.trade;
        d.key[1] = [it.price.map(p => p[0]).join(' / '), it.price.map(p => p[1]).join(' / '), '', true];
        d.place = '대구광역시 ' + it.area; d.dong = it.dong;
      } else if (kind === 'fr') {
        d.cls = ['프랜차이즈', it.cate, it.brand, '양도', it.city];
        d.key[0][1] = it.premium; d.key[1][1] = it.cost; d.key[2][1] = it.sales; d.key[3][1] = it.profit; d.key[3][2] = '순수익률 ' + it.rate;
      }
    }
    return { kind, d, item: it || UI.allItems().find(i => i.id === d.id) };
  }

  /* 막대 그래프: 항목별 비율 */
  function costBar(bar) {
    const sum = bar.parts.reduce((a, p) => a + p[1], 0);
    return '<p class="cb_total"><span>' + bar.name + '</span><strong class="txt_num">' + bar.total + '</strong></p>' +
      '<div class="cb_bar" aria-hidden="true">' + bar.parts.map((p, i) => '<span class="cb_seg s' + i + '" data-w="' + (p[1] / sum * 100).toFixed(1) + '"></span>').join('') + '</div>' +
      '<ul class="cb_legend">' + bar.parts.map((p, i) => '<li><i class="cb_dot s' + i + '" aria-hidden="true"></i>' + p[0] + ' <b class="txt_num">' + p[2] + '</b></li>').join('') + '</ul>' +
      '<p class="dt_src">' + bar.note + '</p>';
  }
  const pairs = list => list.map(p => '<div><dt>' + p[0] + '</dt><dd>' + (p[1] === '회신 대기' ? '<em class="wait_txt">회신 대기</em>' : esc(p[1])) + '</dd></div>').join('');

  function profitBox(p) {
    let acc = 0;
    const ncol = 6;
    const stops = p.rows.map((r, i) => { const a = acc; acc += r[2]; return 'var(--chart_' + (i % ncol) + ') ' + a + '% ' + acc + '%'; }).join(', ');
    return '<ul class="pf_stats">' + p.stats.map(s => '<li><span>' + s[0] + '</span><strong class="txt_num">' + s[1] + '</strong>' + (s[2] ? '<small>' + s[2] + '</small>' : '') + '</li>').join('') + '</ul>' +
      '<div class="pf_split">' +
        '<div class="pf_donut" data-stops="' + stops + '" role="img" aria-label="월 매출 구성: ' + p.rows.map(r => r[0] + ' ' + r[2] + '%').join(', ') + '">' +
          '<span><small>월매출</small><b class="txt_num">' + p.sales + '</b></span></div>' +
        '<table class="tb_normal pf_tbl"><caption>월 매출 구성 (한 달 기준 · 월매출 ' + p.sales + ')</caption>' +
          '<colgroup><col><col class="width30"><col class="width20"></colgroup>' +
          '<thead><tr><th scope="col">항목</th><th scope="col">금액</th><th scope="col">비율</th></tr></thead><tbody>' +
          p.rows.map((r, i) => '<tr' + (r[0] === '월수익' ? ' class="pf_net"' : '') + '><th scope="row"><i class="cb_dot c' + (i % ncol) + '" aria-hidden="true"></i>' + r[0] + '</th><td class="txt_num">' + r[1] + '</td><td class="txt_num">' + r[2] + '%</td></tr>').join('') +
          '</tbody><tfoot><tr><th scope="row">월매출 합계</th><td class="txt_num">' + p.sales + '</td><td class="txt_num">100%</td></tr></tfoot></table>' +
      '</div>';
  }
  function reCostBox(c) {
    return '<div class="rc_wrap">' +
      '<div class="rc_box"><p class="rc_lbl">처음 한 번 입주할 때</p><p class="rc_val"><span>보증금</span> <b class="txt_num">' + c.dep + '</b></p><p class="dt_src">계약이 끝나면 돌려받는 돈 · 권리금 협의</p></div>' +
      '<div class="rc_box"><p class="rc_lbl">매달 나가는 돈 · 월 고정비</p><p class="rc_val"><b class="txt_num">' + c.fixed + '</b> <small>' + c.vat + '</small></p>' +
        '<div class="cb_bar" aria-hidden="true">' + c.parts.map((p, i) => '<span class="cb_seg s' + i + '" data-w="' + p[2] + '"></span>').join('') + '</div>' +
        '<ul class="cb_legend">' + c.parts.map((p, i) => '<li><i class="cb_dot s' + i + '" aria-hidden="true"></i>' + p[0] + ' <b class="txt_num">' + p[1] + '</b> (' + p[2] + '%)</li>').join('') + '</ul>' +
        '<p class="dt_src">1년이면 ' + c.year + ' · 부가세 10%(월세 · 관리비)는 별도입니다.</p></div>' +
    '</div>';
  }

  document.addEventListener('DOMContentLoaded', () => {
    const { kind, d, item } = pick();
    const isRe = kind === 're';
    document.body.dataset.kind = kind;
    document.title = d.title + ' | 매물 상세 | 상권닥터';
    $('[data-kind-tit]').textContent = isRe ? '부동산 매물' : '프랜차이즈 매물';
    const crumb = $('[data-crumb]');
    crumb.textContent = isRe ? '부동산' : '프랜차이즈';
    crumb.href = UI.url(isRe ? 'realestate' : 'franchise');
    document.querySelectorAll(isRe ? '[data-fr-only], [data-transfer-only]' : '[data-re-only]').forEach(el => { el.hidden = true; });
    if (kind === 'new') document.querySelectorAll('[data-transfer-only]').forEach(el => { el.hidden = true; });
    document.body.dataset.notice = isRe ? '대구 · 경북 전 지역 매물 상담 053-269-5699' : '프랜차이즈 전문 상담 053-269-5699';
    UI.initNotice();

    /* 사진 */
    const main = $('[data-main-photo]');
    const cnt = $('[data-photo-cnt]');
    const thumbs = $('[data-thumbs]');
    const setPhoto = i => {
      main.src = imgPath(d.photos[i]);
      main.alt = d.title + ' 사진 ' + (i + 1);
      cnt.textContent = (i + 1) + ' / ' + d.photoTotal;
      thumbs.querySelectorAll('button').forEach((b, k) => b.setAttribute('aria-pressed', String(k === i)));
    };
    thumbs.innerHTML = d.photos.map((p, i) => '<li><button type="button" aria-pressed="false" aria-label="사진 ' + (i + 1) + ' 크게 보기"><img src="' + imgPath(p) + '" alt="" width="160" height="120"></button>' +
      (i === d.photos.length - 1 && d.photoTotal > d.photos.length ? '<span class="dt_more txt_num" aria-hidden="true">+' + (d.photoTotal - d.photos.length) + '</span>' : '') + '</li>').join('');
    thumbs.addEventListener('click', e => { const b = e.target.closest('button'); if (b) setPhoto([...thumbs.querySelectorAll('button')].indexOf(b)); });
    setPhoto(0);

    /* 요약 */
    $('[data-meta]').innerHTML = '매물번호 <b>' + d.id + '</b> · 조회수 ' + d.views + ' · ' + d.checked + ' 확인';
    const st = STATUS[d.status];
    $('[data-status]').innerHTML = '<span class="badge md ' + st[0] + '">' + st[1] + '</span>';
    $('[data-title]').textContent = d.title;
    const tags = (d.urgent ? ['<span class="badge md urgent">급매</span>'] : []).concat(d.fresh ? ['<span class="badge md new_open">신규 창업 · 무권리</span>'] : [])
      .concat(d.tags.map(t => '<span class="badge md">' + esc(t) + '</span>'));
    $('[data-cls]').innerHTML = tags.join('') + '<span class="dt_cls_txt">' + d.cls.map(esc).join(' · ') + '</span>';
    $('[data-key]').innerHTML = d.key.map(k => '<div' + (k[3] ? ' class="pt"' : '') + '><dt>' + k[0] + '</dt><dd><span class="txt_num">' +
      (k[3] ? k[1].split(' / ').map(v => '<b>' + v + '</b>').join(' / ') : esc(k[1])) + '</span>' + (k[2] ? '<small>' + k[2] + '</small>' : '') + '</dd></div>').join('');
    $('[data-basis]').textContent = d.basis || '';
    $('[data-basis]').hidden = !d.basis;
    const fav = $('.fav_btn.dt');
    fav.dataset.fav = d.id;
    fav.setAttribute('aria-label', d.title + ' 찜하기');
    const favOn = App.store.get('sk13_fav', []).some(f => f.id === d.id);
    fav.setAttribute('aria-pressed', String(favOn));
    fav.innerHTML = icon(favOn ? 'bxs-heart' : 'bx-heart');
    $('[data-copy-link]').addEventListener('click', () => UI.copy(location.href, '이 매물 주소를 복사했어요'));

    /* 구성 막대 · 인수 정보 */
    if (d.bar) { $('[data-bar-name]').textContent = d.bar.name; $('[data-bar]').innerHTML = costBar(d.bar); }
    if (d.take) $('[data-take]').innerHTML = pairs(d.take);

    /* 위치 (부동산만) */
    if (isRe) {
      $('[data-place]').innerHTML = icon('bx-map') + esc(d.place);
      const p = MOCK.dongPos[d.dong] || [61, 53];
      const pinBox = document.querySelector('[data-map] [data-pins]');
      pinBox.innerHTML = UI.pin(p[0], p[1], icon('bx-map-pin') + esc(d.dong) + ' 일대', 'tabindex="-1" aria-hidden="true"', 'here');
      UI.placePins(pinBox);
      UI.initMap(document.querySelector('[data-map]'), { max: 4, start: 2, cx: p[0], cy: p[1] });
      $('[data-copy-addr]').addEventListener('click', () => UI.copy(d.place));
    }

    /* ② 비용 · 수익 */
    const costTit = $('[data-cost-tit]');
    if (isRe) { costTit.textContent = '비용 상세'; $('[data-cost]').innerHTML = reCostBox(d.cost); }
    else if (d.profit) { costTit.textContent = '수익 · 경비 (한 달 기준 · 월매출 ' + d.profit.sales + ')'; $('[data-cost]').innerHTML = profitBox(d.profit); }
    else costTit.closest('section').hidden = true;
    document.querySelectorAll('[data-w]').forEach(s => s.style.setProperty('--w', s.dataset.w + '%'));
    const donut = $('.pf_donut');
    if (donut) donut.style.setProperty('--stops', donut.dataset.stops);

    /* ③ 매물 정보 · 시설 · 건물 · 특징 */
    $('[data-info]').innerHTML = pairs(d.info);
    $('[data-facts]').innerHTML = d.facts.map(f => '<li>' + icon(f[0]) + '<span>' + f[1] + '</span><b>' + esc(f[2]) + '</b></li>').join('');
    if (d.building) $('[data-building]').innerHTML = pairs(d.building);
    $('[data-feats]').innerHTML = d.feats.map(f => '<li>' + icon('bx-check') + esc(f) + '</li>').join('');
    $('[data-desc]').textContent = d.desc;

    /* 담당자 · 진단 신청 */
    $('[data-agent-role]').textContent = d.agent.role;
    $('[data-agent-name]').textContent = d.agent.name;
    document.querySelectorAll('[data-agent-tel]').forEach(a => { a.href = 'tel:' + d.agent.tel; if (a.matches('.agent_tel')) a.textContent = d.agent.tel; });
    document.querySelectorAll('[data-diag]').forEach(a => { a.href = UI.url('consult', { type: 'diag', no: d.id }); });
    $('[data-report-id]').textContent = d.id;
    $('[data-report-tit]').textContent = d.title;
    const pop = document.getElementById('pop_report');
    pop.addEventListener('click', e => { if (e.target === pop) App.closeModal(pop); });

    /* 연관 매물 */
    const tA = $('[data-rel="a"]'), tB = $('[data-rel="b"]');
    let relA, relB;
    if (isRe) {
      const base = item || MOCK.reAll[0];
      tA.textContent = '같은 유형 매물 · ' + base.type;
      tB.textContent = '같은 지역 매물 · ' + base.gu;
      relA = MOCK.reAll.filter(i => i.id !== base.id && i.typeKey === base.typeKey);
      relB = MOCK.reAll.filter(i => i.id !== base.id && i.gu === base.gu);
    } else {
      const base = item || MOCK.frAll[0];
      tA.textContent = '같은 업종 매물 · ' + base.cate;
      tB.textContent = '같은 지역 매물 · ' + base.city;
      relA = MOCK.frAll.filter(i => i.id !== base.id && i.cateKey === base.cateKey);
      relB = MOCK.frAll.filter(i => i.id !== base.id && i.cityKey === base.cityKey);
    }
    const pool = isRe ? MOCK.reAll : MOCK.frAll;
    const fill4 = list => list.concat(pool.filter(i => list.indexOf(i) < 0 && i.id !== d.id)).slice(0, 4);
    const ul = $('[data-rel-list]');
    const drawRel = list => { ul.innerHTML = fill4(list).map(i => '<li>' + UI.anyCard(i) + '</li>').join(''); };
    Kit.initTabs($('.dt_sec [role="tablist"]'), tab => {
      $('#rel_panel').hidden = false;
      $('#rel_panel').setAttribute('aria-labelledby', tab.id);
      drawRel(tab.dataset.rel === 'a' ? relA : relB);
    });
    drawRel(relA);

    /* 최근 본 매물 (이 기기 저장, 최대 20건) */
    const rec = App.store.get('sk13_recent', []).filter(r => r !== d.id);
    App.store.set('sk13_recent', [d.id].concat(rec).slice(0, 20));
  });
})();
