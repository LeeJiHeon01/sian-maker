<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- S-03 프랜차이즈 · 업종으로 찾기: 업종 아이콘(같은 화면 거르기) · 권리금 · 창업예산 · 월수익 · 검색 · '양도'만 · 목록(추천 우선 → 최신) --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_17/include/head.jsp" %>
  <title>업종으로 찾기 | 프랜차이즈 | 상권닥터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_17/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_17/franchise/category/categoryList.js" defer></script>
</head>
<body data-page="franchise" data-notice="프랜차이즈 전문 상담 053-269-5699" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_17/include/header.jsp" %>

  <main id="main" class="sub_wrap" tabindex="-1">
    <div class="sub_top">
      <div class="inner sub_top_in">
        <nav class="location" aria-label="현재 위치">
          <ol>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp"><i class="bx bx-home" aria-hidden="true"></i><span class="sr_only">홈</span></a></li>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp">프랜차이즈</a></li>
            <li aria-current="page">업종으로 찾기</li>
          </ol>
        </nav>
        <h1 class="sub_tit">프랜차이즈</h1>
      </div>
    </div>
    <div class="sub_tab_menu">
      <div class="inner sub_tab_in">
        <nav aria-label="프랜차이즈 하위 메뉴">
          <ul>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp" aria-current="page">업종으로 찾기</a></li>
            <li><a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/brand/brandList.jsp">브랜드로 찾기</a></li>
          </ul>
        </nav>
        <div class="rank_bar sm" data-state="closed">
          <p class="rank_lbl" id="rank_t"><i class="bx bx-trending-up" aria-hidden="true"></i>주간 조회 순위</p>
          <ol class="rank_roll" aria-labelledby="rank_t"></ol>
          <div class="rank_ctrl">
            <button class="rank_stop" type="button" aria-pressed="false" aria-label="순위 자동 넘김 정지"></button>
            <button class="rank_more" type="button" aria-expanded="false" aria-controls="rank_all" aria-label="주간 조회 순위 1~8위 펼치기"><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
          </div>
          <ol class="rank_all" id="rank_all" aria-label="주간 조회 순위 1~8위 (11. 2. ~ 11. 8. 기준)" hidden></ol>
        </div>
      </div>
    </div>

    <div class="inner sub_con">
      <section class="fr_cate" aria-labelledby="cate_t">
        <h2 class="sr_only" id="cate_t">업종 바로가기</h2>
        <ul class="cate_row" data-cate-pick></ul>
      </section>

      <div class="filter_wrap">
        <div class="filter_bar" data-filter>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_prem" data-sum="prem"><span>권리금</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_prem" hidden>
              <p class="flt_tit">권리금</p>
              <div class="chip_list" data-group="prem">
                <button class="chip" type="button" aria-pressed="false" data-val="lt1">1억 미만</button>
                <button class="chip" type="button" aria-pressed="false" data-val="1to2">1억~2억</button>
                <button class="chip" type="button" aria-pressed="false" data-val="2to5">2억~5억</button>
                <button class="chip" type="button" aria-pressed="false" data-val="gt5">5억 이상</button>
              </div>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_cost" data-sum="cost"><span>창업예산</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_cost" hidden>
              <p class="flt_tit">창업예산</p>
              <div class="chip_list" data-group="cost">
                <button class="chip" type="button" aria-pressed="false" data-val="lt1">~1억</button>
                <button class="chip" type="button" aria-pressed="false" data-val="1to2">1억~2억</button>
                <button class="chip" type="button" aria-pressed="false" data-val="2to3">2억~3억</button>
                <button class="chip" type="button" aria-pressed="false" data-val="gt3">3억~</button>
              </div>
              <p class="flt_note">창업예산 = 양도는 인수비용(권리금 + 가맹비용 + 보증금), 신규 창업은 창업비용(보증금 + 가맹 · 교육비 + 인테리어) 기준 · 자동 계산</p>
            </div>
          </div>
          <div class="flt_item">
            <button class="flt_btn" type="button" aria-expanded="false" aria-controls="fl_profit" data-sum="profit"><span>월수익</span><span class="flt_val"></span><i class="bx bx-chevron-down" aria-hidden="true"></i></button>
            <div class="flt_layer" id="fl_profit" hidden>
              <p class="flt_tit">월수익</p>
              <div class="chip_list" data-group="profit">
                <button class="chip" type="button" aria-pressed="false" data-val="lt500">~500만</button>
                <button class="chip" type="button" aria-pressed="false" data-val="500to1000">500만~1,000만</button>
                <button class="chip" type="button" aria-pressed="false" data-val="gt1000">1,000만~</button>
              </div>
              <p class="flt_note">월순수익(자동 계산) 기준</p>
            </div>
          </div>
          <button class="flt_reset" type="button" data-reset><i class="bx bx-revision" aria-hidden="true"></i>초기화</button>
          <form class="flt_search" role="search" data-search>
            <label class="sr_only" for="fr_q">프랜차이즈 매물 검색 (1~30자)</label>
            <input id="fr_q" name="q" type="search" maxlength="30" placeholder="프랜차이즈 매물 검색">
            <button class="btn btn-dark" type="submit">검색</button>
          </form>
        </div>
      </div>

      <section class="list_sec" aria-labelledby="list_t">
        <div class="bbs_top">
          <h2 class="total" id="list_t"><span data-cate-name>프랜차이즈 매물 전체 업종</span> · <b data-count>0</b>건</h2>
          <div class="bbs_opt">
            <label class="flt_check"><input type="checkbox" data-transfer> '양도'만 보기</label>
            <span class="sort_txt">추천 우선 → 최신순</span>
          </div>
        </div>
        <ul class="card_list" aria-busy="true" data-list></ul>
        <button class="more_btn" type="button" data-more hidden>더 보기<i class="bx bx-chevron-down" aria-hidden="true"></i></button>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_17/include/footer.jsp" %>
</body>
</html>
