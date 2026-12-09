<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-09 창업후기 상세 · 전문가 진단(리포트) 상세: ?id= (후기 1~12, 리포트 101~)
     후기는 고민 → 진단 → 결과로 읽히고, 아래에서 비슷한 매물 · 상담 신청으로 이어진다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>창업후기 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_13/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_13/review/list/reviewDetail.js" defer></script>
</head>
<body data-page="review" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_13/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_13/review/list/reviewList.jsp">창업후기</a></li>
            <li aria-current="page" data-crumb>후기 상세</li>
          </ol>
        </nav>
        <p class="sub_tit">창업후기</p>
      </div>
    </div>

    <div class="inner sub_con">
      <article class="bbsView story_view">
        <header class="bbsView_header">
          <p class="bbsView_tit"><span class="state" data-cate></span></p>
          <h1 class="story_h" data-title></h1>
          <p class="story_lead" data-sum></p>
        </header>
        <div class="bbsView_body">
          <figure class="story_photo"><img src="" alt="" width="1200" height="675" data-photo></figure>

          <section class="story_steps" aria-labelledby="steps_t" data-review-only>
            <h2 class="sm_tit" id="steps_t">고민에서 결과까지</h2>
            <ol class="step_list" data-steps></ol>
          </section>

          <div class="bbsView_contents" data-body></div>
        </div>
        <div class="btn_wrap">
          <a class="btn btn-line-dark btn_left" href="${pageContext.request.contextPath}/jsp/sian_13/review/list/reviewList.jsp"><i class="bx bx-list-ul" aria-hidden="true"></i>목록</a>
          <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_13/consult/apply/consultForm.jsp?type=diag"><i class="bx bx-message-square-detail" aria-hidden="true"></i>상담 신청</a>
        </div>
        <nav class="view_paging" aria-label="이전 · 다음 글"><dl data-paging></dl></nav>
      </article>

      <section class="sub_sec story_rel" aria-labelledby="rel_t">
        <div class="tit_wrap">
          <h2 class="sm_tit" id="rel_t">비슷한 매물 보기</h2>
          <a class="link_more" href="#" data-rel-more>더 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
        </div>
        <ul class="card_list" data-rel></ul>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
