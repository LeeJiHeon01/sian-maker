<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 14 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_14/include/head.jsp" %>
  <title>컴포넌트 모음 | 한빛시 청년창업지원센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_14/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>한빛시 청년창업지원센터(시안 14) 메인에 쓰인 조각입니다. 새 화면을 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_14/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 상태</a><a href="#u-now">접수 중 카드</a><a href="#u-tl">공고 타임라인</a><a href="#u-stg">계단 탭</a><a href="#u-crs">교육 카드</a><a href="#u-spc">공간 칸</a><a href="#u-news">소식 · FAQ</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · D-day · 탭</h2><code>css/sian_14/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>사업 신청 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
          <a class="btn btn_line" href="#" data-soon>공고문 보기</a>
          <a class="btn btn_sm btn_line" href="#" data-soon>예약</a>
          <button class="arw_btn" type="button" aria-label="다음"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          <a class="link_more" href="#" data-soon>공고 전체 보기 <span class="btn_ar" aria-hidden="true"><svg viewBox="0 0 16 16"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></span></a>
        </div>
        <div class="uic_row mt_24">
          <b class="dd dd_hot txt_num">D-3</b><b class="dd dd_open txt_num">D-15</b><b class="dd dd_soon txt_num">12.08 시작</b><b class="dd dd_end">마감</b>
          <div class="tabs" role="tablist" aria-label="탭 예시" data-ui-init="initTabBox"><button class="tab" type="button" role="tab" id="ut-1" aria-controls="up-1" aria-selected="true">공지사항</button><button class="tab" type="button" role="tab" id="ut-2" aria-controls="up-2" aria-selected="false" tabindex="-1">자료실</button></div>
        </div>
        <div id="up-1" role="tabpanel" aria-labelledby="ut-1" class="uic_note">공지사항 패널</div>
        <div id="up-2" role="tabpanel" aria-labelledby="ut-2" class="uic_note" hidden>자료실 패널</div>
      </section>

      <section class="uic_sec" id="u-now" aria-labelledby="u-now-t">
        <div class="uic_lbl"><h2 id="u-now-t">지금 접수 중 카드</h2><code>UI.nowCard · css .now_card</code></div>
        <div class="on_dark uic_dark"><ul class="uic_row" data-ui="nowCard" data-mock="programs" data-limit="3"></ul></div>
      </section>

      <section class="uic_sec" id="u-tl" aria-labelledby="u-tl-t">
        <div class="uic_lbl"><h2 id="u-tl-t">공고 타임라인 (상태 원 + 카드)</h2><code>UI.tlItem · css .tl</code></div>
        <div class="uic_pn uic_pn_sf"><ol class="tl" data-ui="tlItem" data-mock="programs" data-limit="4"></ol></div>
      </section>

      <section class="uic_sec" id="u-stg" aria-labelledby="u-stg-t">
        <div class="uic_lbl"><h2 id="u-stg-t">창업 단계 계단 탭 + 추천 목록</h2><code>UI.initStage(요소) · css .stg_tab .stg_pn</code></div>
        <div class="stg" data-ui-init="initStage">
          <div class="stg_tabs" role="tablist" aria-label="창업 단계"></div>
          <div class="stg_pn" id="u-stg-panel" role="tabpanel" tabindex="0"></div>
        </div>
      </section>

      <section class="uic_sec" id="u-crs" aria-labelledby="u-crs-t">
        <div class="uic_lbl"><h2 id="u-crs-t">교육과정 사진 카드 슬라이드 (짙은 바탕, 세로 눈금)</h2><code>UI.courseCard · UI.LISTS.courses</code></div>
        <div class="on_dark uic_dark">
          <div class="uic_row mb_16"><div class="sl_ctrl" data-target="u-edu-rail"><button class="arw_btn" type="button" data-prev aria-label="이전 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M14 9H4M8 4.5L3.5 9 8 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p><button class="arw_btn" type="button" data-next aria-label="다음 과정"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
          <div class="slider" id="u-edu-rail" data-list="courses" aria-label="교육과정 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        </div>
      </section>

      <section class="uic_sec" id="u-spc" aria-labelledby="u-spc-t">
        <div class="uic_lbl"><h2 id="u-spc-t">펼쳐지는 공간 사진 칸</h2><code>UI.initSpace(요소) · css .spc</code></div>
        <div class="spc" data-ui-init="initSpace"></div>
      </section>

      <section class="uic_sec" id="u-news" aria-labelledby="u-news-t">
        <div class="uic_lbl"><h2 id="u-news-t">소식 카드 · 자료 카드(첨부) · FAQ</h2><code>UI.newsCard · UI.fileCard · UI.faqItem + UI.initFaq</code></div>
        <ul class="nws_list" data-ui="newsCard" data-mock="notices" data-limit="2"></ul>
        <ul class="nws_list mt_24" data-ui="fileCard" data-mock="files" data-limit="2"></ul>
        <ul class="faq_list mt_32" data-ui="faqItem" data-mock="faq" data-ui-after="initFaq"></ul>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_14/include/footer.jsp" %>
</body>
</html>
