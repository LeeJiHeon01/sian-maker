<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 시설 예약 내역 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>시설 예약 내역 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/mypage/facility/myFacilityList.js" defer></script>
</head>
<body data-page="my-facility" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp">마이페이지</a></li><li><span aria-current="page">시설 예약 내역</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>시설 예약 내역</h1>
          <p class="sub_desc">신청한 시설 예약의 승인 · 결제 · 이용 상태를 확인하고 취소할 수 있습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="마이페이지 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp" aria-current="page">시설 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/equipment/myEquipmentList.jsp">장비 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/info/myInfoForm.jsp">내 정보 수정</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="my_head" aria-labelledby="me-tit">
        <span class="my_av" aria-hidden="true" data-me-av>김</span>
        <div class="my_who">
          <h2 class="my_name" id="me-tit" data-me-name>회원님</h2>
          <p class="frm_help" data-me-sub></p>
        </div>
        <dl class="my_sum" data-me-sum></dl>
      </section>
      <section aria-labelledby="my-facility-tit">
        <div class="brd_top">
          <h2 class="blk_tit mb_0" id="my-facility-tit">시설 예약 내역</h2>
          <div class="chips" role="group" aria-label="상태로 거르기" data-st-chips></div>
        </div>
        <div class="my_tbl tbl_wrap">
          <table class="tbl">
            <caption class="blind">시설 예약 내역: 예약번호, 시설, 이용 일시, 인원, 요금, 상태, 관리</caption>
            <thead><tr><th scope="col">예약번호</th><th scope="col">시설</th><th scope="col">이용 일시</th><th scope="col">인원</th><th scope="col">요금</th><th scope="col">상태</th><th scope="col">관리</th></tr></thead>
            <tbody data-list aria-live="polite"></tbody>
          </table>
        </div>
        <nav class="pager" aria-label="시설 예약 내역 페이지" data-pager></nav>
      </section>
      <div class="note"><ul><li>이용 3일 전까지 취소하면 전액, 2일 전이면 50%를 돌려 드립니다. 자세한 규정은 <a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a>를 보세요.</li><li>시안 화면입니다. 가상의 회원 "김한결"로 로그인한 상태를 보여 줍니다.</li></ul></div>
    </div>
  </main>
  <%@ include file="/jsp/sian_5/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
