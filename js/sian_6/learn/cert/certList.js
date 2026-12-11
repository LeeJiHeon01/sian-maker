/* certList.js — 수료증 발급: 내 수료 기록(수료 · 미수료) → 미리보기 창 · PDF 내려받기, 수료증 번호 진위 확인 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  const recs = MOCK.myCourses.filter(m => m.status === 'done' || m.status === 'fail');
  UI.initList({
    list: $('[data-list]'), items: recs, per: 10,
    render: m => {
      const c = UI.courseById(m.cid), ok = m.status === 'done', pct = Math.round(m.attend / m.total * 100);
      return '<li class="crt_item' + (ok ? '' : ' is_fail') + '" id="cert-' + m.no + '"><div class="crt_main"><p class="crt_top"><span class="bdg ' + (ok ? 'bdg_done' : 'bdg_off') + '">' + (ok ? '수료' : '미수료') + '</span><span class="txt_num">' + c.period + '</span></p>' +
        '<h3 class="crt_tit">' + esc(c.title) + '</h3><p class="crt_meta">출석 <b class="txt_num">' + m.attend + ' / ' + m.total + '회 (' + pct + '%)</b>' + (ok ? ' · 수료증 번호 <span class="txt_num">' + m.cert + '</span>' : ' · 80% 미만이라 수료증이 발급되지 않아요') + '</p></div>' +
        '<div class="crt_act">' + (ok ? '<button class="btn btn_sm btn_line" type="button" data-view-cert="' + m.no + '">미리보기</button><button class="btn btn_sm btn_pri" type="button" data-dl="수료증_' + m.cert + '.pdf">' + UI.IC.dl + 'PDF 받기</button>' : '<a class="btn btn_sm btn_line" href="' + UI.url('courseList', { st: 'soon' }) + '">다음 기수 보기</a>') + '</div></li>';
    },
    empty: '아직 수료한 과정이 없어요.'
  });
  let cur = null;
  $('[data-list]').addEventListener('click', e => {
    const b = e.target.closest('[data-view-cert]');
    if (!b) return;
    cur = MOCK.myCourses.find(m => m.no === b.dataset.viewCert);
    const c = UI.courseById(cur.cid);
    $('[data-cert]').innerHTML = '<p class="cert_no txt_num">제 ' + cur.cert + ' 호</p><h2 class="cert_tit" id="cert-tit">수 료 증</h2>' +
      '<dl class="cert_kv"><div><dt>성명</dt><dd>' + esc(MOCK.me.name) + '</dd></div><div><dt>과정</dt><dd>' + esc(c.title) + '</dd></div><div><dt>기간</dt><dd class="txt_num">2026. ' + c.period.replace(/\./g, '. ').replace(' – ', ' – 2026. ') + ' (' + c.sessions + '회)</dd></div></dl>' +
      '<p class="cert_txt">위 사람은 한결 AI 교육센터가 운영한 위 과정을 성실히 마쳤으므로 이 증서를 드립니다.</p><p class="cert_sign">한결 AI 교육센터장<span class="cert_seal" aria-hidden="true">한결</span></p>';
    App.openModal('cert-view');
  });
  document.querySelector('[data-cert-dl]').addEventListener('click', () => App.toast('"수료증_' + cur.cert + '.pdf" 내려받기는 실제 사이트에서 동작해요'));
  const form = $('#cv-form');
  UI.liveCheck(form);
  form.addEventListener('submit', e => {
    e.preventDefault();
    if (!UI.checkForm(form)) return;
    const no = $('#cv-no').value.trim().toUpperCase(), hit = MOCK.myCourses.find(m => m.cert === no);
    const res = $('[data-cv-res]');
    res.className = 'cv_res ' + (hit ? 'is_ok' : 'is_no');
    res.innerHTML = hit ? '<b>진짜 수료증입니다.</b> ' + esc(UI.courseById(hit.cid).title) + ' · 수료자 ' + esc(MOCK.me.name.charAt(0)) + '○' + esc(MOCK.me.name.slice(-1)) : '<b>일치하는 수료증이 없어요.</b> 번호를 다시 확인해 주세요.';
  });
  const h = location.hash && document.querySelector(location.hash);
  if (h) h.classList.add('is_hl');
});
