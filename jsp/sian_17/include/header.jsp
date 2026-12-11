<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 17 머리: 띠 공지(설계서 S-01 1번) + 컨테이너 폭 한 줄 헤더(위에 붙어 줄어듦) + 오른쪽 서랍 메뉴(1024 이하)
     대메뉴: 프랜차이즈 · 부동산 · 창업후기 · 상담문의 (C1) / 대표 전화(C2) · 지도로 찾기(C9) · 매물 등록하기(C3)
     연결 주소가 회신 대기인 링크는 data-wait (누르면 안내 토스트) --%>
<a class="skip_link" href="#main">본문 바로가기</a>

<aside class="top_notice" aria-label="띠 공지">
  <div class="inner">
    <span class="top_notice_lbl"><i class="bx bx-phone-call" aria-hidden="true"></i>상담 안내</span>
    <p>대표 전화 <a href="tel:053-269-5699" class="txt_num">053-269-5699</a></p>
  </div>
</aside>

<header class="header_wrap">
  <div class="inner header_in">
    <a class="logo" href="${pageContext.request.contextPath}/jsp/sian_17/index.jsp">
      <img src="${pageContext.request.contextPath}/img/sian_17/logo-symbol.png" alt="" width="34" height="34">
      <span class="logo_txt">상권닥터</span>
    </a>

    <nav class="gnb_nav" aria-label="주 메뉴">
      <ul class="gnb_list">
        <li class="gnb_item" data-state="closed">
          <button class="gnb_link" type="button" aria-expanded="false" aria-controls="sm_fr">프랜차이즈<i class="bx bx-chevron-down" aria-hidden="true"></i></button>
          <div class="sub_menu" id="sm_fr">
            <a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp" data-nav="franchise"><b>업종으로 찾기</b><span>업종 10분류 · 창업예산 · 월수익 · 권리금</span></a>
            <a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/brand/brandList.jsp" data-nav="brand"><b>브랜드로 찾기</b><span>브랜드를 고르면 그 브랜드 매물만</span></a>
          </div>
        </li>
        <li class="gnb_item"><a class="gnb_link" href="${pageContext.request.contextPath}/jsp/sian_17/realestate/list/realestateList.jsp" data-nav="realestate">부동산</a></li>
        <li class="gnb_item"><a class="gnb_link" href="${pageContext.request.contextPath}/jsp/sian_17/review/list/reviewList.jsp" data-nav="review">창업후기</a></li>
        <li class="gnb_item"><a class="gnb_link" href="${pageContext.request.contextPath}/jsp/sian_17/consult/apply/consultForm.jsp" data-nav="consult">상담문의</a></li>
      </ul>
    </nav>

    <div class="top_menu">
      <a class="hd_tel" href="tel:053-269-5699"><i class="bx bx-phone-call" aria-hidden="true"></i><small>대표 전화</small><strong>053-269-5699</strong></a>
      <a class="btn btn-line-primary hd_map" href="${pageContext.request.contextPath}/jsp/sian_17/map/search/mapSearch.jsp"><i class="bx bx-map-alt" aria-hidden="true"></i>지도로 찾기</a>
      <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_17/item/register/registerForm.jsp">매물 등록하기</a>
      <a class="hd_icon" href="${pageContext.request.contextPath}/jsp/sian_17/map/search/mapSearch.jsp" aria-label="지도로 찾기 (전체 화면 지도)"><i class="bx bx-map-alt" aria-hidden="true"></i></a>
      <a class="hd_icon" href="tel:053-269-5699" aria-label="대표 전화 053-269-5699"><i class="bx bx-phone" aria-hidden="true"></i></a>
      <button class="all_menu_btn" type="button" aria-expanded="false" aria-controls="all_menu" aria-label="전체 메뉴 열기"><i class="bx bx-menu" aria-hidden="true"></i></button>
    </div>
  </div>
</header>

<div class="all_dim" aria-hidden="true"></div>
<div class="all_menu" id="all_menu" role="dialog" aria-modal="true" aria-labelledby="all_menu_t" data-state="closed">
  <div class="all_menu_top">
    <strong id="all_menu_t">전체 메뉴</strong>
    <button class="all_close_btn" type="button" data-close-menu aria-label="전체 메뉴 닫기"><i class="bx bx-x" aria-hidden="true"></i></button>
  </div>
  <div class="all_menu_body">
    <form class="all_search" role="search" action="${pageContext.request.contextPath}/jsp/sian_17/search/result/searchResult.jsp"-form>
      <label class="sr_only" for="all_q">통합 검색</label>
      <input id="all_q" name="q" type="search" maxlength="50" placeholder="지역 · 업종 · 브랜드 · 매물번호">
      <button class="btn btn-primary btn-icon" type="submit" aria-label="검색"><i class="bx bx-search" aria-hidden="true"></i></button>
    </form>
    <ul class="all_list">
      <li>
        <a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp" data-nav="franchise">프랜차이즈<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
        <div class="all_sub">
          <a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/category/categoryList.jsp">업종으로 찾기</a>
          <a href="${pageContext.request.contextPath}/jsp/sian_17/franchise/brand/brandList.jsp">브랜드로 찾기</a>
        </div>
      </li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_17/realestate/list/realestateList.jsp" data-nav="realestate">부동산<i class="bx bx-chevron-right" aria-hidden="true"></i></a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_17/review/list/reviewList.jsp" data-nav="review">창업후기<i class="bx bx-chevron-right" aria-hidden="true"></i></a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_17/consult/apply/consultForm.jsp" data-nav="consult">상담문의<i class="bx bx-chevron-right" aria-hidden="true"></i></a></li>
      <li><a href="${pageContext.request.contextPath}/jsp/sian_17/about/intro/about.jsp">상권닥터 소개<i class="bx bx-chevron-right" aria-hidden="true"></i></a></li>
    </ul>
  </div>
  <div class="all_util">
    <a class="btn btn-line-primary" href="${pageContext.request.contextPath}/jsp/sian_17/map/search/mapSearch.jsp"><i class="bx bx-map-alt" aria-hidden="true"></i>지도로 찾기</a>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/jsp/sian_17/item/register/registerForm.jsp">매물 등록하기</a>
  </div>
</div>
