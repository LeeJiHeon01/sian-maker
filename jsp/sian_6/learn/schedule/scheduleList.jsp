<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 교육 일정 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>교육 일정 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/learn/schedule/scheduleList.js" defer></script>
</head>
<body data-page="schedule" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/schedule/scheduleList.jsp">학습지원</a></li><li><span aria-current="page">교육 일정</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>교육 일정</h1>
          <p class="sub_desc">개강 · 접수 · 행사 일정을 달력과 목록으로 확인하세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="학습지원 메뉴">
          <p class="snb_tit" aria-hidden="true">학습지원</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/schedule/scheduleList.jsp" aria-current="page">교육 일정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/cert/certList.jsp">수료증 발급<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/laptop/laptopForm.jsp">노트북 대여<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="cal cal_wide" aria-labelledby="cal-title">
          <div class="cal_head">
            <h2 class="cal_tit" id="cal-title">월간 일정</h2>
            <div class="cal_nav">
              <button class="rnd_btn" type="button" data-cal="prev" aria-label="이전 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <p class="cal_mon txt_num" aria-live="polite" data-cal-month>2026년 11월</p>
              <button class="rnd_btn" type="button" data-cal="next" aria-label="다음 달"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
              <button class="btn btn_sm btn_line" type="button" data-cal="today">오늘</button>
            </div>
          </div>
          <table class="cal_tbl">
            <caption class="blind" data-cal-caption>2026년 11월 교육 일정</caption>
            <thead><tr><th scope="col" class="is_sun">일</th><th scope="col">월</th><th scope="col">화</th><th scope="col">수</th><th scope="col">목</th><th scope="col">금</th><th scope="col" class="is_sat">토</th></tr></thead>
            <tbody data-cal-body></tbody>
          </table>
          <ul class="cal_lgd" aria-label="일정 구분"><li><span class="dot dot_edu"></span>교육</li><li><span class="dot dot_event"></span>행사</li><li><span class="dot dot_ntc"></span>접수 · 안내</li></ul>
          <div class="cal_list blind"><h3 class="cal_ltit">이달의 주요 일정</h3><ul data-cal-list></ul></div>
        </div>
        <section class="blk" aria-labelledby="ev-tit">
          <div class="blk_head"><h2 class="blk_tit" id="ev-tit">다가오는 일정</h2><div class="chips" data-chips="type" role="group" aria-label="일정 구분"><button class="chip" type="button" data-v="all" aria-pressed="true">전체<span class="chip_cnt" data-cnt="all"></span></button><button class="chip" type="button" data-v="edu" aria-pressed="false">교육<span class="chip_cnt" data-cnt="edu"></span></button><button class="chip" type="button" data-v="event" aria-pressed="false">행사<span class="chip_cnt" data-cnt="event"></span></button><button class="chip" type="button" data-v="notice" aria-pressed="false">접수 · 안내<span class="chip_cnt" data-cnt="notice"></span></button></div></div>
          <ul class="evl" data-list aria-label="다가오는 일정"></ul>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
