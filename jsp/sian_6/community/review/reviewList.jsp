<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 수료생 후기 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>수료생 후기 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/community/review/reviewList.js" defer></script>
</head>
<body data-page="review" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/community/notice/noticeList.jsp">커뮤니티</a></li><li><span aria-current="page">수료생 후기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>수료생 후기</h1>
          <p class="sub_desc">수업을 마친 분들이 직접 남긴 이야기예요. 이름은 가운데를 가렸습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="커뮤니티 메뉴">
          <p class="snb_tit" aria-hidden="true">커뮤니티</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/community/notice/noticeList.jsp">공지사항<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/community/review/reviewList.jsp" aria-current="page">수료생 후기<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/community/faq/faqList.jsp">자주 묻는 질문<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/community/qna/qnaList.jsp">Q&amp;A<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="rv_sum" data-rv-sum></div>
        <div class="lst_top">
          <div class="chips" data-chips="who" role="group" aria-label="대상별 후기"><button class="chip" type="button" data-v="all" aria-pressed="true">전체<span class="chip_cnt" data-cnt="all"></span></button><button class="chip" type="button" data-v="60세 이상" aria-pressed="false">어르신<span class="chip_cnt" data-cnt="60세 이상"></span></button><button class="chip" type="button" data-v="직장인" aria-pressed="false">직장인<span class="chip_cnt" data-cnt="직장인"></span></button><button class="chip" type="button" data-v="중학생" aria-pressed="false">청소년<span class="chip_cnt" data-cnt="중학생"></span></button><button class="chip" type="button" data-v="소상공인" aria-pressed="false">소상공인<span class="chip_cnt" data-cnt="소상공인"></span></button><button class="chip" type="button" data-v="성인 누구나" aria-pressed="false">성인 누구나<span class="chip_cnt" data-cnt="성인 누구나"></span></button></div>
          <p class="lst_cnt" data-count aria-live="polite"></p>
        </div>
        <ul class="rvl" data-list aria-label="후기 목록"></ul>
        <nav class="pager" data-pager aria-label="쪽 번호"></nav>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
