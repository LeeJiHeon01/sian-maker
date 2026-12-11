<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 수강 현황 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>수강 현황 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/mypage/course/myCourseList.js" defer></script>
</head>
<body data-page="my-course" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/course/myCourseList.jsp">내 강의실</a></li><li><span aria-current="page">수강 현황</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>수강 현황</h1>
          <p class="sub_desc">신청한 과정의 선정 결과, 출석, 강의 자료를 한곳에서 봐요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="내 강의실 메뉴">
          <p class="snb_tit" aria-hidden="true">내 강의실</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/course/myCourseList.jsp" aria-current="page">수강 현황<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/info/myInfoForm.jsp">내 정보 수정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="myh" aria-label="회원 요약" data-myh></section>
        <div class="lst_top">
          <div class="chips" data-chips="st" role="group" aria-label="수강 상태"><button class="chip" type="button" data-v="now" aria-pressed="true">진행 · 신청<span class="chip_cnt" data-cnt="now"></span></button><button class="chip" type="button" data-v="done" aria-pressed="false">지난 과정<span class="chip_cnt" data-cnt="done"></span></button><button class="chip" type="button" data-v="all" aria-pressed="false">전체<span class="chip_cnt" data-cnt="all"></span></button></div>
          <p class="lst_cnt" data-count aria-live="polite"></p>
        </div>
        <h2 class="blind">수강 과정</h2>
        <ul class="mcl" data-list aria-label="수강 과정"></ul>
        <div class="note note_mint mt_40"><ul><li>시안 화면: 가상의 회원 "윤서진"으로 로그인한 상태입니다.</li><li>신청 취소는 개강 3일 전까지 할 수 있어요.</li></ul></div>
      </div>
    </div>
  </main>
  <%@ include file="/jsp/sian_6/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
