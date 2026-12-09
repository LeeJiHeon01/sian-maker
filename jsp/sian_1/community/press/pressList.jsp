<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 언론보도 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>언론보도 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/community/press/pressList.js" defer></script>
</head>
<body data-page="press" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">커뮤니티</a></li><li><span aria-current="page">언론보도</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>언론보도</h1>
          <p class="sub_desc">한결시민지원원 소식이 실린 기사를 모았습니다. 기사 제목을 누르면 언론사 원문이 새 창으로 열립니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="커뮤니티 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/press/pressList.jsp" aria-current="page">언론보도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/qna/qnaList.jsp">Q&amp;A</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/community/faq/faqList.jsp">FAQ</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="press-tit">
        <h2 class="blind" id="press-tit">언론보도 목록</h2>
        <div class="brd_top">
          <p class="brd_cnt" data-count aria-live="polite"></p>
          <form class="srch" data-srch role="search" aria-label="언론보도 검색">
          <label class="blind" for="s-f">검색 항목</label>
          <select class="srch_sel" id="s-f" name="f"><option value="title">제목</option><option value="press">언론사</option></select>
          <label class="blind" for="s-q">검색어</label>
          <input class="input" id="s-q" name="q" type="search" placeholder="검색어를 입력하세요">
          <button class="btn btn_pri" type="submit">검색</button>
        </form>
        </div>
        <ul class="press_list" data-list aria-busy="true"></ul>
        <nav class="pager" aria-label="언론보도 페이지" data-pager></nav>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
