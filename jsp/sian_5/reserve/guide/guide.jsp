<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 이용 안내 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>이용 안내 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
</head>
<body data-page="guide" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><span aria-current="page">이용 안내</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>이용 안내</h1>
          <p class="sub_desc">예약 절차 · 운영 시간 · 요금 · 취소 규정을 한 화면에 모았습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/facility/facilityList.jsp">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/reserve/guide/guide.jsp" aria-current="page">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section aria-labelledby="flow-tit">
        <h2 class="blk_tit" id="flow-tit">예약은 이렇게 진행돼요</h2>
        <ol class="flow">
          <li><b>회원 로그인</b><p>개인 · 단체 회원 모두 예약할 수 있어요.</p></li>
          <li><b>날짜 · 시간 신청</b><p>매달 25일 10시에 다음 달 예약이 열려요.</p></li>
          <li><b>승인 문자</b><p>2일(근무일) 안에 결과를 보내 드려요.</p></li>
          <li><b>요금 결제</b><p>승인 후 3일 안에 마이페이지에서 결제해요.</p></li>
          <li><b>이용</b><p>시작 10분 전부터 들어갈 수 있어요.</p></li>
        </ol>
      </section>

      <section aria-labelledby="time-tit" class="guide_two">
        <div>
          <h2 class="blk_tit" id="time-tit">운영 시간</h2>
          <div class="tbl_wrap"><table class="tbl">
            <caption class="blind">운영 시간: 구분, 평일, 토요일, 일요일 · 공휴일</caption>
            <thead><tr><th scope="col">구분</th><th scope="col">평일</th><th scope="col">토요일</th><th scope="col">일 · 공휴일</th></tr></thead>
            <tbody>
              <tr><th scope="row">회의실 · 강의실</th><td>09:00–21:00</td><td>09:00–18:00</td><td>휴관</td></tr>
              <tr><th scope="row">한결홀</th><td>09:00–22:00</td><td>09:00–22:00</td><td>휴관</td></tr>
              <tr><th scope="row">스튜디오</th><td>10:00–20:00</td><td>휴관</td><td>휴관</td></tr>
              <tr><th scope="row">열린 작업실</th><td colspan="3">매일 08:00–22:00 (설 · 추석 연휴 휴관)</td></tr>
              <tr><th scope="row">장비 대여 창구</th><td>10:00–19:00</td><td>휴무</td><td>휴무</td></tr>
            </tbody>
          </table></div>
        </div>
        <div>
          <h2 class="blk_tit" id="dc-tit">요금 감면</h2>
          <div class="tbl_wrap"><table class="tbl">
            <caption class="blind">감면 대상과 비율, 필요 서류</caption>
            <thead><tr><th scope="col">대상</th><th scope="col">감면</th><th scope="col">필요 서류</th></tr></thead>
            <tbody>
              <tr><th scope="row" class="ta_left">한결시 등록 비영리단체</th><td class="is_strong">50%</td><td>단체 등록증</td></tr>
              <tr><th scope="row" class="ta_left">장애인 단체 · 장애인 개인</th><td class="is_strong">50%</td><td>단체 등록증 · 장애인 등록증</td></tr>
              <tr><th scope="row" class="ta_left">청년 단체 (19–39세 70% 이상)</th><td class="is_strong">50%</td><td>구성원 명단</td></tr>
              <tr><th scope="row" class="ta_left">한결시 · 출연기관 공무</th><td class="is_strong">100%</td><td>공문</td></tr>
            </tbody>
          </table></div>
        </div>
      </section>

      <section aria-labelledby="fee-tit">
        <h2 class="blk_tit" id="fee-tit">시설 이용 요금</h2>
        <div class="tbl_wrap"><table class="tbl">
          <caption class="blind">시설별 이용 요금: 분류, 시설, 위치, 수용 인원, 요금, 예약 단위</caption>
          <thead><tr><th scope="col">분류</th><th scope="col">시설</th><th scope="col">위치</th><th scope="col">수용</th><th scope="col">요금</th><th scope="col">예약 단위</th></tr></thead>
          <tbody><tr><td>회의실</td><th scope="row" class="ta_left">대회의실 A</th><td>본관 3층</td><td class="txt_num">24명</td><td class="txt_num is_strong">20,000원</td><td>1시간</td></tr><tr><td>회의실</td><th scope="row" class="ta_left">전망 세미나실</th><td>본관 7층</td><td class="txt_num">12명</td><td class="txt_num is_strong">12,000원</td><td>1시간</td></tr><tr><td>회의실</td><th scope="row" class="ta_left">소회의실 B</th><td>본관 3층</td><td class="txt_num">8명</td><td class="txt_num is_strong">8,000원</td><td>1시간</td></tr><tr><td>강당</td><th scope="row" class="ta_left">한결홀</th><td>별관 1층</td><td class="txt_num">180명</td><td class="txt_num is_strong">150,000원</td><td>4시간</td></tr><tr><td>다목적실</td><th scope="row" class="ta_left">다목적 강의실</th><td>별관 2층</td><td class="txt_num">48명</td><td class="txt_num is_strong">30,000원</td><td>1시간</td></tr><tr><td>스튜디오</td><th scope="row" class="ta_left">녹음 · 팟캐스트 스튜디오</th><td>별관 지하 1층</td><td class="txt_num">4명</td><td class="txt_num is_strong">15,000원</td><td>1시간</td></tr><tr><td>스튜디오</td><th scope="row" class="ta_left">1인 영상 촬영 부스</th><td>별관 지하 1층</td><td class="txt_num">2명</td><td class="txt_num is_strong">10,000원</td><td>1시간</td></tr><tr><td>공유오피스</td><th scope="row" class="ta_left">열린 작업실</th><td>본관 2층</td><td class="txt_num">40석</td><td class="txt_num is_strong">무료 (회원)</td><td>-</td></tr></tbody>
        </table></div>
        <p class="frm_help mt_12">요금은 부가세를 포함한 금액입니다. 냉 · 난방비는 따로 받지 않습니다.</p>
      </section>

      <section aria-labelledby="cc-tit">
        <h2 class="blk_tit" id="cc-tit">취소 · 환불 규정</h2>
        <div class="tbl_wrap"><table class="tbl">
          <caption class="blind">취소 시점별 환불 비율</caption>
          <thead><tr><th scope="col">취소 시점</th><th scope="col">환불</th><th scope="col">비고</th></tr></thead>
          <tbody>
            <tr><th scope="row">이용 3일 전까지</th><td class="is_strong">전액</td><td class="ta_left">마이페이지에서 바로 취소</td></tr>
            <tr><th scope="row">이용 2일 전</th><td class="is_strong">50%</td><td class="ta_left">마이페이지에서 바로 취소</td></tr>
            <tr><th scope="row">이용 전날 · 당일</th><td class="is_strong">환불 없음</td><td class="ta_left">연락 없이 오지 않으면 다음 달 예약 제한</td></tr>
            <tr><th scope="row">기관 사정 · 천재지변</th><td class="is_strong">전액</td><td class="ta_left">문자로 따로 안내</td></tr>
          </tbody>
        </table></div>
      </section>

      <section aria-labelledby="ask-tit">
        <h2 class="blk_tit" id="ask-tit">문의</h2>
        <dl class="kv">
          <div><dt>시설 예약</dt><dd>시설운영팀 <a class="txt_num" href="tel:031-555-0131">031-555-0131</a> (평일 09:00–18:00)</dd></div>
          <div><dt>장비 대여</dt><dd>장비대여팀 <a class="txt_num" href="tel:031-555-0142">031-555-0142</a> (평일 10:00–19:00)</dd></div>
          <div><dt>자주 묻는 질문</dt><dd><a href="${pageContext.request.contextPath}/jsp/sian_5/community/faq/faqList.jsp">FAQ에서 먼저 찾아보세요</a></dd></div>
        </dl>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
