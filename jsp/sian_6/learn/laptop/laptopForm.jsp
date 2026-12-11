<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 노트북 대여 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>노트북 대여 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/learn/laptop/laptopForm.js" defer></script>
</head>
<body data-page="laptop" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/schedule/scheduleList.jsp">학습지원</a></li><li><span aria-current="page">노트북 대여</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>노트북 대여</h1>
          <p class="sub_desc">수강 기간 동안 노트북을 무료로 빌려 드려요. 첫 수업 날 교육장에서 받습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="학습지원 메뉴">
          <p class="snb_tit" aria-hidden="true">학습지원</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/schedule/scheduleList.jsp">교육 일정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/cert/certList.jsp">수료증 발급<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/learn/laptop/laptopForm.jsp" aria-current="page">노트북 대여<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="blk" aria-labelledby="lp-tit">
          <h2 class="blk_tit" id="lp-tit">빌릴 수 있는 노트북</h2>
          <ul class="lap" data-lap></ul>
        </section>
        <section class="blk" aria-labelledby="lf-tit">
          <h2 class="blk_tit" id="lf-tit">대여 신청</h2>
          <div class="card_frm" data-step-root>
            <div data-step="1">
              <form class="frm" id="lp-form" novalidate>
                <div class="frm_row"><label class="frm_lbl" for="lp-course">수강 과정<span class="req" aria-hidden="true">*</span></label><select class="input" id="lp-course" required data-name="수강 과정" aria-describedby="lp-course-h"><option value="">과정을 고르세요</option></select><p class="frm_help" id="lp-course-h">선정됐거나 수강 중인 과정만 보여요.</p><p class="frm_err" aria-live="polite"></p></div>
                <fieldset class="frm_row"><legend class="frm_lbl">기종<span class="req" aria-hidden="true">*</span></legend><div class="opts" data-lp-kinds></div><p class="frm_err" aria-live="polite"></p></fieldset>
                <fieldset class="frm_row"><legend class="frm_lbl">받는 곳<span class="req" aria-hidden="true">*</span></legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="lp-take" value="desk" required data-name="받는 곳" ><span class="chk_box"></span><span>교육장 1층 안내 데스크</span></label><label class="chk chk_radio"><input type="radio" name="lp-take" value="room" ><span class="chk_box"></span><span>수업 강의실 (첫날 강사에게)</span></label></div><p class="frm_err" aria-live="polite"></p></fieldset>
                <div class="frm_row"><label class="frm_lbl" for="lp-memo">요청 사항</label><textarea class="input" id="lp-memo" maxlength="200" placeholder="예) 마우스도 필요해요."></textarea><p class="frm_help" id="lp-memo-h">선택 · 200자 이내</p><p class="frm_err" aria-live="polite"></p></div>
                <div class="frm_row"><label class="chk"><input type="checkbox" id="lp-agree" required data-name="대여 약속" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 마지막 수업 날 반납하고, 잃어버리거나 부서지면 수리비 일부를 낼 수 있다는 데 동의합니다.</span></label><p class="frm_err" aria-live="polite"></p></div>
              </form>
              <div class="frm_act"><button class="btn btn_pri" type="submit" form="lp-form">대여 신청</button></div>
            </div>
            <div class="done" data-step="2" hidden>
              <span class="apd_icon" aria-hidden="true"><svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22"/><path d="M14 24.5l7 7 13-14" fill="none" stroke-width="3.4" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
              <h3 class="done_tit" tabindex="-1">대여 신청이 됐어요</h3>
              <p class="done_desc" data-lp-done></p>
              <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_6/mypage/course/myCourseList.jsp">내 강의실</a><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_6/learn/schedule/scheduleList.jsp">교육 일정 보기</a></div>
            </div>
          </div>
        </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
