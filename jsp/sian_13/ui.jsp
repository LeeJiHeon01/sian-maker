<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 13 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_13/include/head.jsp" %>
  <title>컴포넌트 모음 | 한빛시 청년창업지원센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_13/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한빛시 청년창업지원센터(시안 13) 메인에 쓰인 조각입니다. 새 화면을 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_13/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 상태</a><a href="#u-cal">마감 달력</a><a href="#u-biz">공고 표</a><a href="#u-crs">교육 카드</a><a href="#u-rsv">예약 현황</a><a href="#u-news">소식 · 첨부 · 행사</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 상태 · 칩 · 탭 · 선택 상자</h2><code>css/sian_13/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>사업 신청 <span class="btn_ar" aria-hidden="true">→</span></a>
          <a class="btn btn_line" href="#" data-soon>공고문 보기</a>
          <a class="btn btn_sm btn_line" href="#" data-soon>예약</a>
          <button class="arw_btn" type="button" aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          <a class="link_more" href="#" data-soon>공고 전체 보기 <span aria-hidden="true">→</span></a>
        </div>
        <div class="uic_row mt_24">
          <span class="badge bd_open">접수 중</span><span class="badge bd_hot">마감 임박</span><span class="badge bd_soon">접수 예정</span><span class="badge bd_end">마감</span>
          <b class="dd dd_hot txt_num">D-3</b><b class="dd dd_open txt_num">D-12</b>
        </div>
        <div class="uic_row mt_24">
          <div class="chips" role="group" aria-label="칩 예시"><button class="chip" type="button" aria-pressed="true">전체 <span class="chip_n txt_num">8</span></button><button class="chip" type="button" aria-pressed="false">접수 중 <span class="chip_n txt_num">3</span></button></div>
          <div class="tabs" role="tablist" aria-label="탭 예시" data-ui-init="initTabBox"><button class="tab" type="button" role="tab" id="ut-1" aria-controls="up-1" aria-selected="true">공지사항</button><button class="tab" type="button" role="tab" id="ut-2" aria-controls="up-2" aria-selected="false" tabindex="-1">자료실</button></div>
          <span class="sel"><label class="blind" for="u-sel">분야</label><select class="sel_in" id="u-sel"><option>전체 분야</option><option>사업화</option></select></span>
        </div>
        <div id="up-1" role="tabpanel" aria-labelledby="ut-1" class="uic_note">공지사항 패널</div>
        <div id="up-2" role="tabpanel" aria-labelledby="ut-2" class="uic_note" hidden>자료실 패널</div>
      </section>

      <section class="uic_sec" id="u-cal" aria-labelledby="u-cal-t">
        <div class="uic_lbl"><h2 id="u-cal-t">마감 · 행사 달력</h2><code>UI.initDeadCal(요소) · css .cal</code></div>
        <div class="cal" data-ui-init="initDeadCal"></div>
      </section>

      <section class="uic_sec" id="u-biz" aria-labelledby="u-biz-t">
        <div class="uic_lbl"><h2 id="u-biz-t">공고 표 (상태 칩 + 표, 좁은 화면 카드)</h2><code>UI.initBizTable(칩, tbody) · UI.bizRow · css .biz_tbl</code></div>
        <div data-ui-init="initBizBox">
        <div class="chips mb_16" role="group" aria-label="공고 상태로 거르기" data-biz-chips></div>
        <div class="biz_wrap">
          <table class="biz_tbl" role="table">
            <caption class="blind">지원사업 공고 목록 예시</caption>
            <colgroup><col class="w_10"><col class="w_10"><col><col class="w_20"><col class="w_10"></colgroup>
            <thead role="rowgroup"><tr role="row"><th scope="col" role="columnheader">상태</th><th scope="col" role="columnheader">분야</th><th scope="col" role="columnheader">사업명</th><th scope="col" role="columnheader">접수 기간</th><th scope="col" role="columnheader">마감</th></tr></thead>
            <tbody role="rowgroup" data-biz></tbody>
          </table>
        </div>
        </div>
      </section>

      <section class="uic_sec" id="u-crs" aria-labelledby="u-crs-t">
        <div class="uic_lbl"><h2 id="u-crs-t">교육 분야 + 교육과정 카드 슬라이드 (짙은 바탕)</h2><code>UI.initEduCats · UI.courseCard · UI.LISTS.courses</code></div>
        <div class="on_dark uic_dark" data-ui-init="initEduBox">
          <ul class="edu_cats" aria-label="교육 분야"></ul>
          <div class="uic_row mt_24 mb_16"><div class="sl_ctrl" data-target="u-edu-rail"><button class="arw_btn" type="button" data-prev aria-label="이전 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p><button class="arw_btn" type="button" data-next aria-label="다음 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
          <div class="slider" id="u-edu-rail" data-list="courses" aria-label="교육과정 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        </div>
      </section>

      <section class="uic_sec" id="u-rsv" aria-labelledby="u-rsv-t">
        <div class="uic_lbl"><h2 id="u-rsv-t">공간 예약 현황 (날짜 탭 + 공간 × 시간 표)</h2><code>UI.initRsv(탭묶음, 패널) · css .rsv</code></div>
        <div data-ui-init="initRsvBox">
          <div class="rsv_days mb_16" role="tablist" aria-label="예약 날짜"></div>
          <div class="rsv" id="u-rsv-panel" role="tabpanel"></div>
        </div>
      </section>

      <section class="uic_sec" id="u-news" aria-labelledby="u-news-t">
        <div class="uic_lbl"><h2 id="u-news-t">소식 한 줄 · 자료(첨부 버튼) · 행사 · 바로가기</h2><code>UI.noticeItem · UI.fileItem · UI.eventItem · UI.quickItem</code></div>
        <ul class="ntc_list" data-ui="noticeItem" data-mock="notices" data-limit="3"></ul>
        <ul class="ntc_list mt_24" data-ui="fileItem" data-mock="files" data-limit="3"></ul>
        <ul class="mt_24" data-ui="eventItem" data-mock="events" data-limit="2"></ul>
        <nav class="mt_24" aria-label="바로가기 예시"><ul class="qk_list" data-ui="quickItem" data-mock="quick"></ul></nav>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_13/include/footer.jsp" %>
</body>
</html>
