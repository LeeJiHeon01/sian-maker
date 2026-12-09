/* scheduleList.js — 교육 일정: 월 달력(UI.initCalendar) + 다가오는 일정 목록 · 구분 칩 */
document.addEventListener('DOMContentLoaded', () => {
  const { esc } = Kit;
  const $ = s => document.querySelector(s);
  UI.initCalendar(document.querySelector('.cal'));
  const TYPE = { edu: '교육', event: '행사', notice: '접수 · 안내' };
  const DOT = { edu: 'dot_edu', event: 'dot_event', notice: 'dot_ntc' };
  const t0 = new Date(); t0.setHours(0, 0, 0, 0);
  const up = MOCK.events.filter(e => UI.parseDate(e.end) >= t0).sort((a, b) => a.start.localeCompare(b.start));
  const range = e => UI.dayLabel(e.start) + (e.end !== e.start ? ' – ' + UI.dayLabel(e.end) : '');
  const lst = UI.initList({
    list: $('[data-list]'), per: 8,
    render: e => '<li class="evl_item"><time class="evl_date txt_num" datetime="' + e.start + '"><b>' + Number(e.start.slice(8)) + '</b><span>' + Number(e.start.slice(5, 7)) + '월 · ' + UI.WEEK[UI.parseDate(e.start).getDay()] + '</span></time>' +
      '<div class="evl_body"><p class="evl_type"><span class="dot ' + DOT[e.type] + '"></span>' + TYPE[e.type] + '</p><p class="evl_tit">' + esc(e.title) + '</p><p class="evl_range txt_num">' + range(e) + '</p></div></li>',
    empty: '다가오는 일정이 없어요.'
  });
  ['edu', 'event', 'notice'].forEach(k => { $('[data-cnt="' + k + '"]').textContent = up.filter(e => e.type === k).length; });
  $('[data-cnt="all"]').textContent = up.length;
  UI.bindChips($('[data-chips="type"]'), v => lst.set(v === 'all' ? up : up.filter(e => e.type === v)));
  lst.set(up);
});
