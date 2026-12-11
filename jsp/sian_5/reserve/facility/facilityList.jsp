<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 시설 예약 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>시설 예약 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/reserve/facility/facilityList.js" defer></script>
</head>
<body data-page="facility" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><span aria-current="page">시설 예약</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>시설 예약</h1>
          <p class="sub_desc">회의실 · 강당 · 스튜디오를 날짜와 인원에 맞춰 찾고 바로 예약하세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp" aria-current="page">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="flt-tit">
        <h2 class="blind" id="flt-tit">시설 찾기 조건</h2>
        <div class="fbar">
          <div class="chips" role="group" aria-label="시설 분류" data-cat-chips></div>
          <div class="fbar_opt">
            <div class="fld">
              <label class="fld_lbl" for="f-people">이용 인원</label>
              <select class="input" id="f-people">
                <option value="0">제한 없음</option>
                <option value="10">10명 이상</option>
                <option value="20">20명 이상</option>
                <option value="40">40명 이상</option>
                <option value="100">100명 이상</option>
              </select>
            </div>
            <label class="chk"><input type="checkbox" id="f-ok"><i aria-hidden="true"></i>지금 예약할 수 있는 곳만</label>
          </div>
        </div>
      </section>

      <section aria-labelledby="fac-tit">
        <div class="list_head">
          <h2 class="blind" id="fac-tit">시설 목록</h2>
          <p class="brd_cnt" data-count aria-live="polite"></p>
          <div class="fld">
            <label class="blind" for="f-sort">정렬</label>
            <select class="input" id="f-sort">
              <option value="base">기본 순</option>
              <option value="cap">많이 들어가는 순</option>
              <option value="fee">요금 낮은 순</option>
            </select>
          </div>
        </div>
        <ul class="cards" data-list aria-busy="true"></ul>
        <nav class="pager" aria-label="시설 목록 페이지" data-pager></nav>
      </section>

      <div class="note">
        <ul>
          <li>매달 <b>25일 10시</b>에 다음 달 예약이 열립니다. 한 단체는 한 달에 최대 12시간까지 예약할 수 있어요.</li>
          <li>승인 문자를 받은 뒤 3일 안에 요금을 내야 예약이 확정됩니다.</li>
          <li>요금 · 감면 · 취소 규정은 <a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a>에서 확인하세요.</li>
        </ul>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
