<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-09 창업후기 목록: 분류 탭(전체 · 창업후기 · 전문가 진단) + 카드 목록. 전문가 진단은 별도 메뉴 없이 이 안의 분류 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>창업후기 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/review/list/reviewList.js" defer></script>
</head>
<body data-page="review" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">창업후기</li>
          </ol>
        </nav>
        <h1 class="sub_tit">창업후기</h1>
      </div>
    </div>

    <div class="inner sub_con">
      <div class="bbs_top">
        <div class="tab_list story_tabs" role="tablist" aria-label="분류">
          <button type="button" role="tab" id="st_all" aria-selected="true" aria-controls="story_panel" data-tab="all">전체</button>
          <button type="button" role="tab" id="st_review" aria-selected="false" aria-controls="story_panel" data-tab="review" tabindex="-1">창업후기</button>
          <button type="button" role="tab" id="st_report" aria-selected="false" aria-controls="story_panel" data-tab="report" tabindex="-1">전문가 진단</button>
        </div>
        <p class="total"><b data-count>0</b>건</p>
      </div>
      <div id="story_panel" role="tabpanel" aria-labelledby="st_all">
        <h2 class="sr_only">글 목록</h2>
        <ul class="card_list story_list" aria-busy="true" data-list></ul>
        <button class="more_btn" type="button" data-more hidden>더 보기<i class="bx bx-chevron-down" aria-hidden="true"></i></button>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
