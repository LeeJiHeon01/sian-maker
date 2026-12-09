<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 자료집 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>자료집 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/archive/book/bookList.js" defer></script>
</head>
<body data-page="books" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/archive/video/videoList.jsp">아카이브</a></li><li><span aria-current="page">자료집</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>자료집</h1>
          <p class="sub_desc">연차 보고서 · 안내서 · 교육 교재를 내려받을 수 있습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="아카이브 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/archive/video/videoList.jsp">영상</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/archive/gallery/galleryList.jsp">이미지</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/archive/book/bookList.jsp" aria-current="page">자료집</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="books-tit">
        <h2 class="blind" id="books-tit">자료집 목록</h2>
        <div class="brd_top">
          <div class="chips" role="group" aria-label="분류" data-cat-chips></div>
          <p class="brd_cnt" data-count aria-live="polite"></p>
        </div>
        <ul class="cards cards_2" data-list aria-busy="true"></ul>
        <nav class="pager" aria-label="자료집 목록 페이지" data-pager></nav>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
