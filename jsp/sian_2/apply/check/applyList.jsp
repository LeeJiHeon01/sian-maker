<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 2 서브 · 신청 확인 · 취소 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_2/include/head.jsp" %>
  <title>신청 확인 · 취소 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_2/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_2/apply/check/applyList.js" defer></script>
</head>
<body data-page="check" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_2/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_2/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/apply/applyForm.jsp">수강신청</a></li><li><span aria-current="page">신청 확인 · 취소</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>신청 확인 · 취소</h1>
          <p class="sub_desc">이름과 휴대전화로 신청 내역을 찾아요. 개강 3일 전까지 취소할 수 있습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="수강신청 메뉴">
          <p class="snb_tit" aria-hidden="true">수강신청</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/apply/applyForm.jsp">온라인 신청<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/check/applyList.jsp" aria-current="page">신청 확인 · 취소<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_2/apply/guide/guide.jsp">수강 자격 · 선정 기준<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="look" aria-labelledby="lk-tit">
          <div class="look_txt"><h2 class="look_tit" id="lk-tit">신청할 때 쓴 정보를 넣어 주세요</h2><p>회원이면 <a href="${pageContext.request.contextPath}/jsp/sian_2/mypage/course/myCourseList.jsp">내 강의실</a>에서 바로 볼 수 있어요.</p></div>
          <form class="frm look_frm" id="lk-form" novalidate>
            <div class="frm_row"><label class="frm_lbl" for="lk-name">이름<span class="req" aria-hidden="true">*</span></label><input class="input" id="lk-name" required data-name="이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_row"><label class="frm_lbl" for="lk-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="lk-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
            <button class="btn btn_pri" type="submit">조회하기</button>
          </form>
          <p class="frm_help">시안 화면: 아무 이름 · 번호나 넣으면 가상의 신청 내역이 나와요.</p>
        </section>
        <section class="blk" data-lk-result hidden aria-labelledby="lr-tit">
          <h2 class="blk_tit" id="lr-tit" tabindex="-1">신청 내역</h2>
          <div class="tbl_wrap">
            <table class="tbl tbl_app">
              <caption class="blind">신청 내역: 신청번호, 과정, 기간, 상태, 관리</caption>
              <thead><tr><th scope="col">신청번호</th><th scope="col">과정</th><th scope="col">기간</th><th scope="col">상태</th><th scope="col">관리</th></tr></thead>
              <tbody data-lk-rows></tbody>
            </table>
          </div>
          <div class="note mt_24"><ul><li>개강 3일 전까지 취소하지 않고 결석하면 다음 학기 우선 선정에서 빠집니다.</li><li>선정 결과 문자를 받지 못했다면 상담 전화 031-555-0240으로 알려 주세요.</li></ul></div>
        </section>
      </div>
    </div>
  </main>
  <%@ include file="/jsp/sian_2/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_2/include/footer.jsp" %>
</body>
</html>
