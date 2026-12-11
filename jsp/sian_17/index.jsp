<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 17 상권닥터 메인 (화면설계서 ver3.0 S-01)
     순서는 설계서 그대로: 통합 검색 → 주간 조회 순위 → 매물 내놓기 입구 → 매물 바로가기(프랜차이즈 · 부동산)
     → 추천 매물(프랜차이즈 먼저) → 최신 매물 → 건물관리 배너 → 창업후기 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>상권닥터 — 프랜차이즈 양도 · 부동산 매물 찾기</title>
  <meta name="description" content="대구 · 경북 프랜차이즈 양도 매물과 상가 · 사무실 · 주거 부동산 매물을 함께 찾고, 내 가게를 내놓는 상권닥터">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/main.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/main.js" defer></script>
</head>
<body data-page="home" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="main_wrap" tabindex="-1">

    <%-- 1. 통합 검색 (S-01 2번) + 주간 조회 순위 (3번) --%>
    <section class="main_visual" aria-labelledby="mv_t">
      <div class="mv_seal" aria-hidden="true"></div>
      <div class="inner mv_in">
        <h1 class="mv_tit" id="mv_t">통합 검색</h1>

        <form class="mv_search" id="mv_search" role="search" novalidate>
          <div class="mv_tabs" role="tablist" aria-label="검색 대상">
            <button type="button" role="tab" id="sc_all" aria-selected="true" aria-controls="mv_field" data-scope="all">전체</button>
            <button type="button" role="tab" id="sc_fr" aria-selected="false" aria-controls="mv_field" data-scope="fr" tabindex="-1">프랜차이즈</button>
            <button type="button" role="tab" id="sc_re" aria-selected="false" aria-controls="mv_field" data-scope="re" tabindex="-1">부동산</button>
          </div>
          <div class="mv_field" id="mv_field" role="tabpanel" aria-labelledby="sc_all">
            <label class="sr_only" for="mv_q">검색어 (1~50자)</label>
            <i class="bx bx-search mv_ic" aria-hidden="true"></i>
            <input id="mv_q" name="q" type="search" maxlength="50" autocomplete="off" placeholder="업종 · 브랜드 · 지역 · 매물 유형 · 매물번호 검색" aria-describedby="mv_ex mv_err">
            <button class="btn btn-primary lg mv_btn" type="submit">검색</button>
          </div>
          <p class="mv_err" id="mv_err" role="alert" hidden></p>
          <div class="mv_ex" id="mv_ex">
            <span class="mv_ex_lbl">예시</span>
            <ul class="mv_ex_list" data-ex></ul>
          </div>
        </form>

        <div class="rank_bar" data-state="closed">
          <p class="rank_lbl" id="rank_t"><i class="bx bx-trending-up" aria-hidden="true"></i>주간 조회 순위</p>
          <ol class="rank_roll" aria-labelledby="rank_t" aria-live="off"></ol>
          <p class="rank_date txt_num"><span class="sr_only">집계 기간 </span>11. 2. ~ 11. 8. 기준</p>
          <div class="rank_ctrl">
            <button class="rank_stop" type="button" aria-pressed="false" aria-label="순위 자동 넘김 정지"></button>
            <button class="rank_more" type="button" aria-expanded="false" aria-controls="rank_all" aria-label="주간 조회 순위 1~8위 펼치기"><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
          </div>
          <ol class="rank_all" id="rank_all" aria-label="주간 조회 순위 1~8위" hidden></ol>
        </div>
      </div>
    </section>

    <%-- 2. 매물 내놓기 입구 (4번) --%>
    <section class="main_sell inner" aria-labelledby="sell_t" data-reveal>
      <div class="sell_head">
        <p class="sell_eye">매물 내놓기</p>
        <h2 class="sell_tit" id="sell_t">가게 · 매물을<br>내놓으시나요?</h2>
      </div>
      <ul class="sell_list">
        <li>
          <a class="sell_link easy" href="${pageContext.request.contextPath}/jsp/sian_17/consult/apply/consultForm.jsp?type=sell">
            <span class="sell_no txt_num">01</span>
            <span class="sell_txt"><b>간편 상담으로 내놓기</b><span>대략적인 정보만 남기면 담당자가 연락드려요</span></span>
            <i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
          </a>
        </li>
        <li>
          <a class="sell_link self" href="${pageContext.request.contextPath}/jsp/sian_17/item/register/registerForm.jsp">
            <span class="sell_no txt_num">02</span>
            <span class="sell_txt"><b>직접 매물 등록하기</b><span>가격 · 사진까지 직접 올려요</span></span>
            <i class="bx bx-right-arrow-alt" aria-hidden="true"></i>
          </a>
        </li>
      </ul>
    </section>

    <%-- 3. 매물 바로가기 (5 · 6번): PC 두 상자 나란히(프랜차이즈 먼저), 768 이하 탭 --%>
    <section class="main_quick" aria-labelledby="quick_t">
      <div class="inner">
        <div class="tit_wrap" data-reveal>
          <div>
            <h2 class="main_tit" id="quick_t">매물 바로가기</h2>
          </div>
        </div>
        <div class="tab_list quick_tabs" role="tablist" aria-label="바로가기 종류">
          <button type="button" role="tab" id="qt_fr" aria-selected="true" aria-controls="qp_fr">프랜차이즈 · 업종</button>
          <button type="button" role="tab" id="qt_re" aria-selected="false" aria-controls="qp_re" tabindex="-1">부동산 · 매물 유형</button>
        </div>
        <div class="quick_boxes" data-reveal>
          <div class="quick_box fr" id="qp_fr" role="tabpanel" aria-labelledby="qt_fr">
            <h3 class="quick_box_tit"><span>프랜차이즈</span> 업종</h3>
            <ul class="cate_list" data-cate="franchise"></ul>
          </div>
          <div class="quick_box re" id="qp_re" role="tabpanel" aria-labelledby="qt_re">
            <h3 class="quick_box_tit"><span>부동산</span> 매물 유형</h3>
            <ul class="cate_list" data-cate="realestate"></ul>
          </div>
        </div>
      </div>
    </section>

    <%-- 4. 추천 매물 두 묶음 (7 · 8 · 9번): 왼쪽 세로 머리 + 오른쪽 프랜차이즈 → 부동산 --%>
    <section class="main_rec" aria-labelledby="rec_t">
      <div class="inner rec_in">
        <div class="rec_head" data-reveal>
          <h2 class="main_tit" id="rec_t">추천<br>매물</h2>
          <p class="main_exp">데이터와 현장정보를 기준으로 선별한 매물입니다</p>
          <span class="rec_rule" aria-hidden="true"></span>
        </div>
        <div class="rec_body">
          <div class="rec_group">
            <div class="rec_group_top">
              <h3 class="rec_group_tit"><span class="kind_lbl fr">프랜차이즈</span>프랜차이즈 추천</h3>
              <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp">프랜차이즈 전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
            </div>
            <ul class="card_list" data-list="frRec" aria-busy="true"></ul>
          </div>
          <div class="rec_group">
            <div class="rec_group_top">
              <h3 class="rec_group_tit"><span class="kind_lbl re">부동산</span>부동산 추천</h3>
              <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_17/realestate/list/realestateList.jsp">부동산 전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
            </div>
            <ul class="card_list" data-list="reRec" aria-busy="true"></ul>
          </div>
        </div>
      </div>
    </section>

    <%-- 5. 최신 매물 (10번): 종류 탭 + 대표 하나 + 줄 목록 --%>
    <section class="main_new" aria-labelledby="new_t">
      <div class="inner">
        <div class="tit_wrap new_top" data-reveal>
          <div>
            <h2 class="main_tit" id="new_t">최신 매물</h2>
          </div>
          <div class="tab_list new_tabs" role="tablist" aria-label="최신 매물 종류">
            <button type="button" role="tab" id="nt_all" aria-selected="true" aria-controls="new_panel" data-kind="all">전체</button>
            <button type="button" role="tab" id="nt_fr" aria-selected="false" aria-controls="new_panel" data-kind="fr" tabindex="-1">프랜차이즈</button>
            <button type="button" role="tab" id="nt_re" aria-selected="false" aria-controls="new_panel" data-kind="re" tabindex="-1">부동산</button>
          </div>
          <a class="link_more new_more" href="${pageContext.request.contextPath}/jsp/sian_17/realestate/list/realestateList.jsp">전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
        </div>
        <div id="new_panel" role="tabpanel" aria-labelledby="nt_all">
          <ul class="new_list" aria-busy="true"></ul>
        </div>
      </div>
    </section>

    <%-- 6. 건물관리 배너 (12번): 외부 사이트 새 창 · 연결 주소 회신 대기 --%>
    <section class="main_banner inner" aria-label="건물관리 바로가기" data-reveal>
      <a class="bn_link" href="#" data-wait>
        <span class="bn_txt">
          <b class="bn_eye">건물 관리</b>
          <strong>상권닥터 건물관리에서 임대 · 시설 · 관리비까지 한 번에</strong>
        </span>
        <span class="bn_go">건물관리 사이트로 이동<i class="bx bx-link-external" aria-hidden="true"></i><span class="sr_only">(새 창)</span></span>
      </a>
    </section>

    <%-- 7. 창업후기 (11번): 4개씩 5초마다 넘김, 올리면 멈춤, ‹ › · 정지 --%>
    <section class="main_review" aria-labelledby="rv_t">
      <div class="inner">
        <div class="tit_wrap" data-reveal>
          <div>
            <h2 class="main_tit" id="rv_t">창업후기</h2>
          </div>
          <div class="rv_side">
            <div class="slide_ctrl" data-slide-ctrl="rv_slide">
              <p class="slide_num"><span data-current>01</span> / <span data-total>03</span></p>
              <div class="slide_btns">
                <button type="button" data-prev aria-label="이전 후기 묶음"><i class="bx bx-chevron-left" aria-hidden="true"></i></button>
                <button type="button" data-stop aria-pressed="false" aria-label="자동 넘김 정지"><i class="bx bx-pause" aria-hidden="true"></i></button>
                <button type="button" data-next aria-label="다음 후기 묶음"><i class="bx bx-chevron-right" aria-hidden="true"></i></button>
              </div>
            </div>
            <a class="link_more" href="${pageContext.request.contextPath}/jsp/sian_17/review/list/reviewList.jsp">전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
          </div>
        </div>
        <div class="slide_box" id="rv_slide" data-reveal>
          <div class="swiper"><div class="swiper-wrapper"></div></div>
        </div>
        <div class="slide_pager" data-slide-pager="rv_slide" role="group" aria-label="후기 묶음 위치"></div>
      </div>
    </section>
  </main>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
