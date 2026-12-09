<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 통합검색 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>통합검색 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/help/search/searchList.js" defer></script>
</head>
<body data-page="search" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/searchList.jsp">이용 도움</a></li><li><span aria-current="page">통합검색</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>통합검색</h1>
          <p class="sub_desc">시설 · 장비 · 공지 · FAQ · 자료를 한 번에 찾습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="이용 도움 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/search/searchList.jsp" aria-current="page">통합검색</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp">이용약관 · 정책</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="srch_big" aria-labelledby="sb-tit">
        <h2 class="blind" id="sb-tit">검색어 입력</h2>
        <form role="search" aria-label="통합검색" data-big-srch>
          <label class="blind" for="big-q">검색어</label>
          <input class="input" id="big-q" name="q" type="search" placeholder="예: 대회의실, 반납, 주차" autocomplete="off">
          <button class="btn btn_pri" type="submit">검색</button>
        </form>
        <p class="srch_hot"><b>많이 찾는 말</b><span data-hot></span></p>
      </section>
      <section aria-labelledby="sr-tit" aria-live="polite">
        <h2 class="blk_tit" id="sr-tit" data-sr-tit>검색어를 입력하세요</h2>
        <div data-sr></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
