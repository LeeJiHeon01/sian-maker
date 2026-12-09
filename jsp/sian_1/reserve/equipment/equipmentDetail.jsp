<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 장비 상세 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>장비 상세 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/reserve/equipment/equipmentDetail.js" defer></script>
</head>
<body data-page="equipment" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><span aria-current="page">장비 상세</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>장비 상세</h1>
          <p class="sub_desc">구성품과 대여 조건을 확인하고 대여 기간을 고르세요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/equipment/equipmentList.jsp" aria-current="page">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/guide/guide.jsp">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <article class="dtl" data-eq aria-busy="true">
        <div class="dtl_media">
          <div class="dtl_main"><img src="${pageContext.request.contextPath}/img/equipment/dslr.jpg" alt="" data-main width="960" height="720"></div>
        </div>
        <div class="dtl_info">
          <p class="dtl_cat" data-cat></p>
          <h2 class="dtl_tit" data-name>장비 정보를 불러오는 중입니다</h2>
          <p class="dtl_desc" data-desc></p>
          <dl class="kv" data-spec></dl>
          <form class="rsum" id="eq-form" novalidate aria-labelledby="eqf-tit">
            <h3 class="rsum_tit" id="eqf-tit">대여 신청</h3>
            <div class="fld">
              <label class="fld_lbl" for="eq-from">받는 날</label>
              <select class="input" id="eq-from" required data-name="받는 날"></select>
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="fld">
              <p class="fld_lbl" id="eq-qty-l">수량</p>
              <div class="qty" role="group" aria-labelledby="eq-qty-l"><button type="button" data-q="-1" aria-label="수량 줄이기">−</button><output data-qty aria-live="polite">1</output><button type="button" data-q="1" aria-label="수량 늘리기">+</button></div>
            </div>
            <p class="rsum_tot"><span>돌려주는 날</span><b class="txt_num" data-back>-</b></p>
            <button class="btn btn_pri" type="submit">대여 신청하기</button>
          </form>
        </div>
      </article>
      <section aria-labelledby="parts-tit">
        <h2 class="blk_tit" id="parts-tit">구성품</h2>
        <div class="tbl_wrap"><table class="tbl">
          <caption class="blind">구성품 목록: 구분, 모델, 수량</caption>
          <thead><tr><th scope="col">구분</th><th scope="col">모델 · 규격</th><th scope="col">수량</th></tr></thead>
          <tbody data-parts></tbody>
        </table></div>
      </section>
      <div class="view_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/reserve/equipment/equipmentList.jsp">장비 목록</a></div>
    </div>
  </main>
  <%@ include file="/jsp/sian_1/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
