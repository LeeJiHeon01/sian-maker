<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 12 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키" · data-ui-init="함수명")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_12/include/head.jsp" %>
  <title>컴포넌트 모음 | 한빛시 생활문화재단</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/common/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_12/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한빛시 생활문화재단(시안 12) 메인에 쓰인 조각입니다. 위 "센터" 줄에서 센터를 고르면 아래 조각도 그 센터 기준으로 바뀝니다. 색 · 글꼴은 css/sian_12/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 배지 · 알약</a><a href="#u-ctr">센터 카드</a><a href="#u-wk">주간 일정</a><a href="#u-shw">공연 현황 표</a><a href="#u-flr">층 도면</a><a href="#u-crs">강좌 탭</a><a href="#u-mag">매거진 · 공지</a><a href="#u-flow">후기 띠</a>
        </nav>
      </header>

      <%@ include file="/jsp/common/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 예매 배지 · 알약 고르기</h2><code>css/sian_12/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>대관 신청<i class="bx bx-right-arrow-alt" aria-hidden="true"></i></a>
          <a class="btn btn_line" href="#" data-soon>3곳 모두 보기</a>
          <a class="btn btn_sm btn_pri" href="#" data-soon>예매</a>
          <button class="sl_btn" type="button" aria-label="다음"><i class="bx bx-chevron-right" aria-hidden="true"></i></button>
          <a class="link_more" href="#" data-soon>전체 보기<i class="bx bx-chevron-right" aria-hidden="true"></i></a>
        </div>
        <div class="uic_row mt_24">
          <span class="bdg bdg_ok"><i class="bx bx-check-circle" aria-hidden="true"></i>예매 중<small class="txt_num">12.18 마감</small></span>
          <span class="bdg bdg_few"><i class="bx bx-time-five" aria-hidden="true"></i>마감 임박<small class="txt_num">D-2</small></span>
          <span class="bdg bdg_end"><i class="bx bx-block" aria-hidden="true"></i>매진</span>
          <button class="pill" type="button" aria-pressed="true">이번 주</button><button class="pill" type="button" aria-pressed="false">12.06–12.12</button>
        </div>
      </section>

      <section class="uic_sec" id="u-ctr" aria-labelledby="u-ctr-t">
        <div class="uic_lbl"><h2 id="u-ctr-t">센터 카드 (전체면 3곳 요약, 센터를 고르면 상세)</h2><code>UI.ctrCard · UI.initMap(카드)</code></div>
        <div class="uic_pn uic_pn_sf"><div class="ctr_card" data-ui-init="initMap" aria-live="polite"></div></div>
      </section>

      <section class="uic_sec" id="u-wk" aria-labelledby="u-wk-t">
        <div class="uic_lbl"><h2 id="u-wk-t">주간 일정 타임라인</h2><code>UI.initWeek(목록, 주고르기)</code></div>
        <div data-ui-init="initWeekBox">
          <div class="d_flex flex_wrap gap_8 mb_24" role="group" aria-label="주 고르기" data-wk-pick></div>
          <ol class="wk" data-wk aria-live="polite"></ol>
        </div>
      </section>

      <section class="uic_sec" id="u-shw" aria-labelledby="u-shw-t">
        <div class="uic_lbl"><h2 id="u-shw-t">공연 예매 현황 표 (남은 좌석 막대)</h2><code>UI.showRow · css .shw_tbl</code></div>
        <div class="tbl_box">
          <div class="tbl_scr" tabindex="0" role="region" aria-label="공연 예매 현황 표 예시">
            <table class="shw_tbl">
              <caption class="blind">공연 예매 현황 예시</caption>
              <colgroup><col><col class="w_15"><col class="w_15"><col class="w_20"><col class="w_15"><col class="w_10"></colgroup>
              <thead><tr><th scope="col">공연</th><th scope="col">날짜</th><th scope="col">센터 · 장소</th><th scope="col">남은 좌석</th><th scope="col">예매 상태</th><th scope="col"><span class="blind">예매</span></th></tr></thead>
              <tbody data-ui="showRow" data-mock="shows" data-limit="3"></tbody>
            </table>
          </div>
        </div>
      </section>

      <section class="uic_sec" id="u-flr" aria-labelledby="u-flr-t">
        <div class="uic_lbl"><h2 id="u-flr-t">층 도면에서 공간 고르기</h2><code>UI.initFloor(요소) · MOCK.floors</code></div>
        <div class="flr" data-ui-init="initFloor"></div>
      </section>

      <section class="uic_sec" id="u-crs" aria-labelledby="u-crs-t">
        <div class="uic_lbl"><h2 id="u-crs-t">강좌 분야 탭 + 넓은 판</h2><code>UI.initCourse(요소)</code></div>
        <div class="crs" data-ui-init="initCourse"></div>
      </section>

      <section class="uic_sec" id="u-mag" aria-labelledby="u-mag-t">
        <div class="uic_lbl"><h2 id="u-mag-t">매거진 카드 슬라이드 · 공지 줄</h2><code>UI.magCard · UI.LISTS.magazine · UI.noticeRow</code></div>
        <div class="sl_ctrl mb_16" data-target="u-mag-rail"><button class="sl_btn" type="button" data-prev aria-label="이전 기사"><i class="bx bx-chevron-left" aria-hidden="true"></i></button><p class="sl_cnt txt_num" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p><button class="sl_btn" type="button" data-next aria-label="다음 기사"><i class="bx bx-chevron-right" aria-hidden="true"></i></button></div>
        <div class="slider" id="u-mag-rail" data-list="magazine" aria-label="매거진 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        <ul class="ntc_list mt_32" data-ui="noticeRow" data-mock="notices" data-limit="3"></ul>
      </section>

      <section class="uic_sec" id="u-flow" aria-labelledby="u-flow-t">
        <div class="uic_lbl"><h2 id="u-flow-t">흐르는 후기 띠 (올리거나 포커스하면 멈춤)</h2><code>UI.initFlow(요소, 후기)</code></div>
        <button class="rvw_stop mb_16" type="button" aria-pressed="false" data-flow-toggle><i class="bx bx-pause" aria-hidden="true"></i><span>흐름 멈추기</span></button>
        <div class="flow" data-ui-init="initFlowBox"></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_12/include/footer.jsp" %>
</body>
</html>
