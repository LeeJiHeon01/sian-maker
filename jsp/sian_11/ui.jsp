<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
  시안 11 컴포넌트 모음 — 메인에 쓰인 조각을 home.css 없이 따로 불러 본 화면.
  여기서 제대로 보이면 다른 페이지에서도 그대로 쓸 수 있다.
  그리는 방법: js/common/ui-catalog.js (data-ui="함수명" data-mock="데이터키")
--%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_11/include/head.jsp" %>
  <title>컴포넌트 모음 | 온누리청년정책센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/legacy/ui-catalog.css">
  <script src="${pageContext.request.contextPath}/js/legacy/ui-catalog.js" defer></script>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_11/include/header.jsp" %>

  <main id="main" class="uic">
    <div class="inner">
      <header class="uic_head">
        <h1>컴포넌트 모음</h1>
        <p>온누리청년정책센터(시안 11) 메인에 쓰인 조각입니다. 새 화면을 만들 때 아래 마크업 · 함수 이름을 그대로 가져다 쓰면 같은 모양으로 나옵니다. 색 · 글꼴은 css/sian_11/tokens.css 에서 옵니다.</p>
        <nav class="uic_toc" aria-label="이 화면 목차">
          <a href="#u-color">색 · 배경</a><a href="#u-type">글자 크기</a><a href="#u-btn">버튼 · 배지</a><a href="#u-pol">정책 표</a><a href="#u-prg">지원사업 카드</a><a href="#u-spc">공간 예약 표</a><a href="#u-due">마감 목록</a><a href="#u-post">게시판 · 달력</a>
        </nav>
      </header>

      <%@ include file="/jsp/legacy/ui-utilities.jsp" %>

      <section class="uic_sec" id="u-btn" aria-labelledby="u-btn-t">
        <div class="uic_lbl"><h2 id="u-btn-t">버튼 · 칩 · 배지</h2><code>css/sian_11/components.css</code></div>
        <div class="uic_row">
          <a class="btn btn_pri" href="#" data-soon>온라인 신청</a>
          <a class="btn btn_line" href="#" data-soon>공고문 보기</a>
          <a class="btn btn_sm btn_line" href="#" data-soon>조건 지우기</a>
          <button class="sq_btn" type="button" aria-label="이전"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
          <a class="link_more" href="#" data-soon>더보기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
        </div>
        <div class="uic_row mt_16">
          <label class="chk_chip"><input type="checkbox" checked><span>주거</span></label>
          <label class="chk_chip"><input type="checkbox"><span>창업</span></label>
          <span class="bdg bdg_hot">D-3</span><span class="bdg bdg_open">접수 중</span><span class="bdg bdg_end">마감</span>
          <span class="fdot fd_job">일자리</span><span class="fdot fd_hus">주거</span><span class="fdot fd_biz">창업</span><span class="fdot fd_fin">복지 · 금융</span><span class="fdot fd_cul">문화 · 교육</span>
        </div>
      </section>

      <section class="uic_sec" id="u-pol" aria-labelledby="u-pol-t">
        <div class="uic_lbl"><h2 id="u-pol-t">정책 표</h2><code>UI.policyRow · css .ptbl (900px 이하 카드형)</code></div>
        <table class="ptbl">
          <caption class="blind">청년정책 예시: 정책명과 주관 기관, 대상 나이, 지원 내용, 신청 기간, 상태</caption>
          <colgroup><col><col class="w_15"><col class="w_25"><col class="w_15"><col class="w_10"></colgroup>
          <thead><tr><th scope="col">정책명 · 주관</th><th scope="col">대상</th><th scope="col">지원 내용</th><th scope="col">신청 기간</th><th scope="col">상태</th></tr></thead>
          <tbody data-ui="policyRow" data-mock="policies" data-limit="3"></tbody>
        </table>
        <code class="uic_code">&lt;tbody data-ui="policyRow" data-mock="policies"&gt;&lt;/tbody&gt;</code>
      </section>

      <section class="uic_sec" id="u-prg" aria-labelledby="u-prg-t">
        <div class="uic_lbl"><h2 id="u-prg-t">지원사업 카드 슬라이드</h2><code>UI.programCard · UI.LISTS.programs · css .pcard</code></div>
        <div class="uic_row mb_16"><div class="sl_ctrl" data-target="u-prg-rail"><p class="sl_cnt" aria-hidden="true"><b data-current>01</b> / <span data-total>01</span></p><button class="sq_btn" type="button" data-prev aria-label="이전 사업"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button><button class="sq_btn" type="button" data-next aria-label="다음 사업"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div></div>
        <div class="slider" id="u-prg-rail" data-list="programs" aria-label="지원사업 예시" aria-busy="true"><div class="swiper"><div class="swiper-wrapper"></div></div></div>
        <code class="uic_code">&lt;div class="slider" id="…" data-list="programs"&gt; → Kit.initSliders(UI.LISTS)</code>
      </section>

      <section class="uic_sec" id="u-spc" aria-labelledby="u-spc-t">
        <div class="uic_lbl"><h2 id="u-spc-t">공간 예약 표 (짙은 바탕)</h2><code>UI.initSpaceBox · css .stbl .slot</code></div>
        <div class="on_dark uic_dark">
          <div class="stbl_wrap" tabindex="0" role="region" aria-label="공간 예약 표 예시" data-ui-init="initSpaceBox">
            <table class="stbl"><caption class="blind">청년공간 시간대별 예약 현황 예시</caption><thead></thead><tbody aria-busy="true"></tbody></table>
          </div>
        </div>
      </section>

      <section class="uic_sec" id="u-due" aria-labelledby="u-due-t">
        <div class="uic_lbl"><h2 id="u-due-t">이번 주 마감 목록 (짙은 바탕)</h2><code>UI.dueItem · css .due_item</code></div>
        <div class="on_dark uic_dark">
          <ol data-ui="dueItem" data-mock="policies" data-limit="3"></ol>
        </div>
      </section>

      <section class="uic_sec" id="u-post" aria-labelledby="u-post-t">
        <div class="uic_lbl"><h2 id="u-post-t">게시판 한 줄 · 정책 달력</h2><code>UI.postItem · UI.initCalendar · css .post_list .cal_tbl</code></div>
        <ul class="post_list" data-ui="postItem" data-mock="notices" data-limit="3"></ul>
        <ul class="post_list mt_24" data-ui="postItem" data-mock="resources" data-limit="2"></ul>
        <div class="uic_pn uic_pn_sf mt_24" data-ui-init="initCalendar"></div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_11/include/footer.jsp" %>
</body>
</html>
