<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 장비 예약 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>장비 예약 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/reserve/equipment/equipmentList.js" defer></script>
</head>
<body data-page="equipment" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><span aria-current="page">장비 예약</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>장비 예약</h1>
          <p class="sub_desc">카메라 · 음향 · VR · 노트북을 하루에서 일주일까지 빌려 갈 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/equipment/equipmentList.jsp" aria-current="page">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="eflt-tit">
        <h2 class="blind" id="eflt-tit">장비 찾기 조건</h2>
        <div class="fbar">
          <div class="chips" role="group" aria-label="장비 분류" data-cat-chips></div>
          <div class="fbar_opt">
            <label class="chk"><input type="checkbox" id="f-ok"><i aria-hidden="true"></i>지금 빌릴 수 있는 장비만</label>
          </div>
        </div>
      </section>
      <section aria-labelledby="eq-tit">
        <div class="list_head">
          <h2 class="blind" id="eq-tit">장비 목록</h2>
          <p class="brd_cnt" data-count aria-live="polite"></p>
        </div>
        <ul class="cards cards_4" data-list aria-busy="true"></ul>
        <nav class="pager" aria-label="장비 목록 페이지" data-pager></nav>
      </section>
      <div class="note">
        <ul>
          <li>장비는 별관 지하 1층 장비 대여 창구에서 평일 10:00–19:00에 받고 돌려줍니다.</li>
          <li>미러리스 카메라는 <b>장비 활용 교육 이수자</b>만 빌릴 수 있어요.</li>
          <li>반납이 늦으면 하루마다 다음 대여가 1일씩 제한됩니다.</li>
        </ul>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
