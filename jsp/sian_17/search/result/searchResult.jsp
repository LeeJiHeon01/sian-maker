<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-13 통합 검색 결과: 대상 탭(걸러 보기) · 다시 검색 · 결과 요약 + 지도로 보기 · 묶음 1 프랜차이즈 → 묶음 2 부동산(0건이면 빈 안내)
     ?q= 검색어 (없으면 시연 예시 '달빛커피'). 매물번호(A9 등)는 결과 화면 없이 매물 상세로 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>통합 검색 결과 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/search/result/searchResult.js" defer></script>
</head>
<body data-page="search" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li aria-current="page">통합 검색</li>
          </ol>
        </nav>
        <h1 class="sub_tit">통합 검색 결과</h1>
      </div>
    </div>

    <div class="inner sub_con">
      <form class="sr_search" id="sr_form" role="search" novalidate>
        <div class="mv_tabs sr_tabs" role="tablist" aria-label="검색 대상 (누르면 결과를 그 종류만 보기)">
          <button type="button" role="tab" id="sc_all" aria-selected="true" aria-controls="sr_result" data-scope="all">전체</button>
          <button type="button" role="tab" id="sc_fr" aria-selected="false" aria-controls="sr_result" data-scope="fr" tabindex="-1">프랜차이즈</button>
          <button type="button" role="tab" id="sc_re" aria-selected="false" aria-controls="sr_result" data-scope="re" tabindex="-1">부동산</button>
        </div>
        <div class="sr_field">
          <label class="sr_only" for="sr_q">검색어 (1~50자)</label>
          <i class="bx bx-search" aria-hidden="true"></i>
          <input id="sr_q" name="q" type="search" maxlength="50" placeholder="업종 · 브랜드 · 지역 · 매물 유형 · 매물번호 검색" aria-describedby="sr_help">
          <button class="btn btn-primary" type="submit">검색</button>
        </div>
        <p class="form_exp" id="sr_help">검색어를 바꿔 다시 찾을 수 있습니다. 매물번호(예: A9)를 넣으면 결과 화면 없이 그 매물 상세로 바로 갑니다.</p>
      </form>

      <div id="sr_result" role="tabpanel" aria-labelledby="sc_all">
        <div class="sr_sum">
          <p data-sum aria-live="polite"></p>
          <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_17/map/search/mapSearch.jsp">지도로 보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>

        <section class="sr_group" aria-labelledby="g_fr_t" data-group="fr">
          <div class="rec_group_top">
            <h2 class="rec_group_tit" id="g_fr_t"><span class="kind_lbl fr">프랜차이즈</span>프랜차이즈 매물 <b class="txt_num" data-cnt-fr>0</b>건</h2>
            <a class="link_more" href="#" data-more-fr>더보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
          </div>
          <ul class="card_list" data-list-fr></ul>
        </section>

        <section class="sr_group" aria-labelledby="g_re_t" data-group="re">
          <div class="rec_group_top">
            <h2 class="rec_group_tit" id="g_re_t"><span class="kind_lbl re">부동산</span>부동산 매물 <b class="txt_num" data-cnt-re>0</b>건</h2>
            <a class="link_more" href="#" data-more-re>더보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
          </div>
          <ul class="card_list" data-list-re></ul>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
