<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 15 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_15/include/head.jsp" %>
  <title>컴포넌트 모음 | 한빛시 생활문화재단</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_15/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한빛시 생활문화재단(시안 15) 메인에 쓰인 조각입니다. 새 화면을 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_15/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 배지 · 칩</a><a href="#u-shw">공연 숫자 줄</a><a href="#u-cal">행사 달력</a><a href="#u-exh">전시</a><a href="#u-crs">강좌 줄 · 미리보기</a><a href="#u-mag">매거진</a><a href="#u-rvw">인용 후기</a><a href="#u-etc">대관 · 공지</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 예매 배지 · 거르기 칩</h2><code>css/sian_15/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>예매하기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
          <a class="btn btn_line" href="#" data-soon>취소표 알림 받기</a>
          <a class="btn btn_sm btn_pri" href="#" data-soon>예매</a>
          <button class="sl_btn" type="button" aria-label="다음"><i class="bx bx-right-arrow-alt" aria-hidden="true"></i></button>
          <a class="link_more" href="#" data-soon>공연 전체 보기<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
        </div>
        <div class="uic_row mt_24">
          <p class="bdg bdg_ok"><span class="bdg_mk" aria-hidden="true"></span>예매 중<span class="bdg_txt txt_num">12.18까지</span></p>
          <p class="bdg bdg_few"><span class="bdg_mk" aria-hidden="true"></span>마감 임박<span class="bdg_txt txt_num">D-2</span></p>
          <p class="bdg bdg_end"><span class="bdg_mk" aria-hidden="true"></span>매진</p>
          <div class="chips" role="group" aria-label="칩 예시"><button class="chip" type="button" aria-pressed="true">전체<span class="chip_cnt txt_num">6</span></button><button class="chip" type="button" aria-pressed="false">한빛<span class="chip_cnt txt_num">2</span></button></div>
        </div>
      </section>

      <section class="uic_sec" id="u-shw" aria-labelledby="u-shw-t">
        <div class="uic_lbl"><h2 id="u-shw-t">공연 큰 날짜 숫자 줄</h2><code>UI.showRow · css .shw_list</code></div>
        <ol class="shw_list" data-ui="showRow" data-mock="shows" data-limit="3"></ol>
      </section>

      <section class="uic_sec" id="u-cal" aria-labelledby="u-cal-t">
        <div class="uic_lbl"><h2 id="u-cal-t">행사 달력 (짙은 바탕, 화살표 키로 날짜 이동)</h2><code>UI.initCal(요소) · css .cal</code></div>
        <div class="on_dark uic_dark"><div class="cal" data-ui-init="initCal"></div></div>
      </section>

      <section class="uic_sec" id="u-exh" aria-labelledby="u-exh-t">
        <div class="uic_lbl"><h2 id="u-exh-t">전시 — 사진 + 겹친 글 상자 · 작은 전시 줄</h2><code>UI.exhiMain · UI.exhiItem</code></div>
        <div data-ui="exhiMain" data-mock="exhibitions" data-ui-single></div>
        <ul class="exh_more" data-ui="exhiItem" data-mock="exhibitions" data-limit="2"></ul>
      </section>

      <section class="uic_sec" id="u-crs" aria-labelledby="u-crs-t">
        <div class="uic_lbl"><h2 id="u-crs-t">강좌 줄 목록 + 미리보기 (올리면 바뀜)</h2><code>UI.courseRow · UI.coursePv · UI.initCourse</code></div>
        <div class="crs">
          <ul class="crs_list" data-ui="courseRow" data-mock="courses" data-limit="4"></ul>
          <div class="crs_pv" data-ui="coursePv" data-mock="courses" data-ui-single></div>
        </div>
      </section>

      <section class="uic_sec" id="u-mag" aria-labelledby="u-mag-t">
        <div class="uic_lbl"><h2 id="u-mag-t">매거진 모자이크 (첫 칸 크게, 사진 없는 글 칸)</h2><code>UI.magCard · UI.magAll</code></div>
        <div class="mag" data-ui="magCard" data-mock="magazine" data-limit="1"></div>
        <div class="mag_col mt_32" data-ui="magCard" data-mock="magazine" data-ui-arg="1"></div>
      </section>

      <section class="uic_sec" id="u-rvw" aria-labelledby="u-rvw-t">
        <div class="uic_lbl"><h2 id="u-rvw-t">큰 인용 후기 슬라이드 (칸 막대 위치 표시)</h2><code>UI.reviewSlide · UI.LISTS.reviews</code></div>
        <div class="slider" id="u-rvw-rail" data-list="reviews" aria-label="후기 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        <div class="sl_ctrl jc_center mt_16" data-target="u-rvw-rail"><button class="sl_btn" type="button" data-prev aria-label="이전 후기"><i class="bx bx-left-arrow-alt" aria-hidden="true"></i></button><p class="sl_cnt txt_num" aria-hidden="true"><b data-current>01</b> / <span data-total>01</span></p><button class="sl_btn" type="button" data-next aria-label="다음 후기"><i class="bx bx-right-arrow-alt" aria-hidden="true"></i></button></div>
      </section>

      <section class="uic_sec" id="u-etc" aria-labelledby="u-etc-t">
        <div class="uic_lbl"><h2 id="u-etc-t">대관 줄(짙은 칸) · 공지 줄</h2><code>UI.rentRow · UI.noticeRow</code></div>
        <div class="rent on_dark uic_dark"><ul class="rent_list" data-ui="rentRow" data-mock="centers"></ul></div>
        <ul class="ntc_list mt_32" data-ui="noticeRow" data-mock="notices" data-limit="3"></ul>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_15/include/footer.jsp" %>
</body>
</html>
