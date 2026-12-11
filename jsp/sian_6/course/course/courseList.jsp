<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 전체 과정 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>전체 과정 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/course/course/courseList.js" defer></script>
</head>
<body data-page="course" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp">교육과정</a></li><li><span aria-current="page">전체 과정</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>전체 과정</h1>
          <p class="sub_desc">대상 · 수준 · 접수 상태로 골라 보세요. 한결시민이면 수강료는 무료입니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="교육과정 메뉴">
          <p class="snb_tit" aria-hidden="true">교육과정</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp" aria-current="page">전체 과정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/course/visit/visitForm.jsp">찾아가는 교육<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="cfl" role="group" aria-label="과정 거르기">
          <div class="chips" data-chips="state" role="group" aria-label="접수 상태"><button class="chip" type="button" data-v="open" aria-pressed="true">모집 중<span class="chip_cnt" data-cnt="open"></span></button><button class="chip" type="button" data-v="soon" aria-pressed="false">접수 예정<span class="chip_cnt" data-cnt="soon"></span></button><button class="chip" type="button" data-v="end" aria-pressed="false">지난 과정<span class="chip_cnt" data-cnt="end"></span></button><button class="chip" type="button" data-v="all" aria-pressed="false">전체<span class="chip_cnt" data-cnt="all"></span></button></div>
          <div class="cfl_sel">
            <label class="blind" for="f-level">수준</label>
            <select class="input" id="f-level"><option value="">모든 수준</option><option value="intro">입문</option><option value="apply">활용</option><option value="pro">실무</option></select>
            <label class="blind" for="f-target">대상</label>
            <select class="input" id="f-target"><option value="">모든 대상</option><option>성인 누구나</option><option>직장인</option><option>60세 이상</option><option>중학생</option><option>소상공인</option></select>
            <label class="chk"><input type="checkbox" id="f-saved" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>찜한 과정만</span></label>
          </div>
        </div>
        <div class="lst_top">
          <p class="lst_cnt" data-count aria-live="polite"></p>
          <form class="srch" data-srch role="search" aria-label="과정 검색">
          <label class="blind" for="s-q">검색어</label><input id="s-q" name="q" type="search" placeholder="과정 이름으로 찾기">
          <button type="submit" aria-label="검색"><svg viewBox="0 0 24 24" aria-hidden="true"><circle cx="11" cy="11" r="6.5" fill="none" stroke="currentColor" stroke-width="2"/><path d="M16 16l4.5 4.5" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></button>
        </form>
        </div>
        <h2 class="blind">과정 목록</h2>
        <ul class="crs_grid" data-list aria-label="과정 목록"></ul>
        <nav class="pager" data-pager aria-label="쪽 번호"></nav>
        <div class="note note_mint mt_40"><ul><li>찾는 과정이 없나요? 단체(10명 이상)라면 <a href="${pageContext.request.contextPath}/jsp/sian_6/course/visit/visitForm.jsp">찾아가는 교육</a>으로 원하는 곳에서 들을 수 있어요.</li><li>접수 예정 과정은 접수 시작일 오전 9시에 신청 버튼이 열립니다.</li></ul></div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
