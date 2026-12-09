<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 시설 상세 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>시설 상세 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/reserve/facility/facilityDetail.js" defer></script>
</head>
<body data-page="facility" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 예약</a></li><li><span aria-current="page">시설 상세</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>시설 상세</h1>
          <p class="sub_desc">사진 · 설비 · 요금을 확인하고 원하는 날짜와 시간을 고르세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp" aria-current="page">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/guide/guide.jsp">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <article class="dtl" data-fac aria-busy="true">
        <div class="dtl_media">
          <div class="dtl_main"><img src="${pageContext.request.contextPath}/img/facility/conference-room.jpg" alt="" data-main width="960" height="720"></div>
          <div class="dtl_thumbs" role="group" aria-label="사진 고르기" data-thumbs></div>
        </div>
        <div class="dtl_info">
          <p class="dtl_cat" data-cat></p>
          <h2 class="dtl_tit" data-name>시설 정보를 불러오는 중입니다</h2>
          <p class="dtl_desc" data-desc></p>
          <dl class="kv" data-spec></dl>
          <p class="dtl_price" data-price></p>
          <ul class="amen" aria-label="갖춘 설비" data-amen></ul>
        </div>
      </article>

      <section aria-labelledby="pick-tit" id="pick">
        <h2 class="blk_tit" id="pick-tit">날짜 · 시간 고르기</h2>
        <p class="blk_sub">오늘부터 2주 안의 날짜를 고를 수 있어요. 일요일은 휴관입니다.</p>
        <div class="pick" data-picker>
          <div class="pick_main">
            <div class="dstrip" role="group" aria-label="이용 날짜" data-dates></div>
            <div>
              <h3 class="fs_title mb_8" data-slot-date aria-live="polite">날짜를 먼저 고르세요</h3>
              <div class="slots" role="group" aria-label="이용 시간 (여러 개 고를 수 있음)" data-slots></div>
              <p class="slot_lgd" aria-hidden="true"><span><i></i>고를 수 있음</span><span><i class="i_sel"></i>고른 시간</span><span><i class="i_off"></i>예약 마감</span></p>
            </div>
          </div>
          <section class="pick_side" aria-labelledby="rsum-tit">
            <div class="rsum">
              <h3 class="rsum_tit" id="rsum-tit">예약 요약</h3>
              <dl aria-live="polite">
                <div><dt>시설</dt><dd data-s-name>-</dd></div>
                <div><dt>날짜</dt><dd data-s-date>-</dd></div>
                <div><dt>시간</dt><dd data-s-time>-</dd></div>
              </dl>
              <p class="rsum_tot"><span>예상 요금</span><b class="txt_num" data-s-fee>0원</b></p>
              <a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityForm.jsp" data-go-reserve aria-disabled="true">예약 신청하기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a>
              <p class="frm_help">감면 대상이면 신청서에서 증빙을 올리면 요금이 줄어듭니다.</p>
            </div>
          </section>
        </div>
      </section>

      <section aria-labelledby="rule-tit">
        <h2 class="blk_tit" id="rule-tit">이용 전에 꼭 읽어 주세요</h2>
        <div class="note note_warn">
          <ul>
            <li>예약한 시간 10분 전부터 들어갈 수 있고, 끝나는 시간까지 원래대로 정리해야 합니다.</li>
            <li>회의실에는 뚜껑 있는 음료만 가지고 들어갈 수 있습니다.</li>
            <li>시설 · 설비가 망가지면 실비를 배상합니다. 문제가 생기면 바로 시설운영팀(031-555-0131)에 알려 주세요.</li>
          </ul>
        </div>
      </section>

      <div class="view_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 목록</a></div>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
