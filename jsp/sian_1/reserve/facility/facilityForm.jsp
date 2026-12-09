<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 시설 예약 신청 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>시설 예약 신청 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/reserve/facility/facilityForm.js" defer></script>
</head>
<body data-page="facility" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 · 장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 예약</a></li><li><span aria-current="page">예약 신청</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>시설 예약 신청</h1>
          <p class="sub_desc">날짜 · 시간을 확인하고 신청 정보를 적으면 2일 안에 승인 결과를 알려 드려요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="시설 · 장비 예약 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp" aria-current="page">시설 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/equipment/equipmentList.jsp">장비 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/reserve/guide/guide.jsp">이용 안내</a></li></ul></div></nav>

    <div class="inner sub_body">
      <ol class="steps" aria-label="신청 단계" data-steps>
        <li class="step" aria-current="step">예약 내용 확인</li>
        <li class="step">신청 정보 입력</li>
        <li class="step">신청 완료</li>
      </ol>

      <section data-step="1" aria-labelledby="st1-tit">
        <h2 class="blk_tit" id="st1-tit">예약 내용 확인</h2>
        <dl class="kv" data-r-sum></dl>
        <p class="frm_help mt_12">날짜나 시간을 바꾸려면 <a data-r-back href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 상세로 돌아가세요</a>.</p>
        <div class="frm_act"><a class="btn btn_line" data-r-back href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">다시 고르기</a><button class="btn btn_pri" type="button" data-next>신청 정보 입력 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button></div>
      </section>

      <section data-step="2" aria-labelledby="st2-tit" hidden>
        <h2 class="blk_tit" id="st2-tit">신청 정보 입력</h2>
        <p class="blk_sub"><span class="req" aria-hidden="true">*</span> 표시는 꼭 적어야 하는 항목입니다.</p>
        <form class="frm" id="r-form" novalidate>
          <div class="frm_row">
            <p class="frm_lbl" id="r-type-l">신청자 구분<span class="req" aria-hidden="true">*</span></p>
            <div class="frm_ctl"><div class="opts" role="radiogroup" aria-labelledby="r-type-l">
              <label class="rdo"><input type="radio" name="rtype" value="me" checked><i aria-hidden="true"></i>개인</label>
              <label class="rdo"><input type="radio" name="rtype" value="org"><i aria-hidden="true"></i>단체 · 기관</label>
            </div></div>
          </div>
          <div class="frm_row" data-org-row hidden>
            <label class="frm_lbl" for="r-org">단체 이름<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="r-org" required data-name="단체 이름" autocomplete="organization"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-name">신청자 이름<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="r-name" required data-name="신청자 이름" autocomplete="name" value="김한결"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-phone">휴대폰<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="r-phone" type="tel" required data-name="휴대폰 번호" data-check="phone" autocomplete="tel" placeholder="010-0000-0000"><p class="frm_help">승인 결과를 문자로 보내 드려요.</p><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-mail">이메일</label>
            <div class="frm_ctl"><input class="input" id="r-mail" type="email" data-name="이메일" data-check="email" autocomplete="email" placeholder="name@example.com"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-people">이용 인원<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><div class="frm_inl"><input class="input" id="r-people" type="number" min="1" required data-name="이용 인원" inputmode="numeric"> 명</div><p class="frm_help" data-cap-help></p><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-purpose">이용 목적<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><select class="input" id="r-purpose" required data-name="이용 목적">
              <option value="">고르세요</option><option>회의 · 워크숍</option><option>교육 · 강의</option><option>공연 · 행사</option><option>촬영 · 녹음</option><option>동아리 · 모임</option>
            </select><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-desc">행사 내용</label>
            <div class="frm_ctl"><textarea class="input" id="r-desc" maxlength="500" placeholder="어떤 모임인지, 필요한 설비가 있는지 적어 주세요."></textarea><p class="frm_help"><span data-len>0</span> / 500자</p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="r-dc">감면 대상</label>
            <div class="frm_ctl">
              <select class="input" id="r-dc"><option value="0">해당 없음</option><option value="50">한결시 등록 비영리단체 (50%)</option><option value="50">장애인 단체 (50%)</option><option value="50">청년 단체 (50%)</option></select>
              <div data-dc-file hidden><label class="fld_lbl" for="r-file">증빙 서류</label><input class="input" id="r-file" type="file" accept=".pdf,.jpg,.png,.hwp"><p class="frm_help">PDF · JPG · PNG · HWP, 10MB 이하</p></div>
            </div>
          </div>
          <div class="frm_row">
            <p class="frm_lbl">동의<span class="req" aria-hidden="true">*</span></p>
            <div class="frm_ctl">
              <label class="chk"><input type="checkbox" id="r-ag1" required data-name="개인정보 수집 · 이용"><i aria-hidden="true"></i>개인정보 수집 · 이용에 동의합니다. (이름 · 휴대폰 · 이메일, 이용 후 1년 보관)</label>
              <label class="chk"><input type="checkbox" id="r-ag2" required data-name="시설 이용 수칙"><i aria-hidden="true"></i>시설 이용 수칙과 취소 · 환불 규정을 읽었습니다.</label>
              <p class="frm_err" aria-live="polite"></p>
            </div>
          </div>
        </form>
        <div class="rsum mt_24"><p class="rsum_tot"><span>예상 요금 (감면 반영)</span><b class="txt_num" data-r-fee>0원</b></p></div>
        <div class="frm_act"><button class="btn btn_line" type="button" data-prev>이전</button><button class="btn btn_pri" type="submit" form="r-form">신청하기</button></div>
      </section>

      <section data-step="3" aria-labelledby="st3-tit" hidden>
        <div class="done">
          <span class="done_ic"><svg viewBox="0 0 36 36" aria-hidden="true"><path d="M9 18.5l6 6L27 12" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
          <h2 class="done_tit" id="st3-tit" tabindex="-1">예약 신청을 받았어요</h2>
          <p>2일(근무일) 안에 승인 결과를 문자로 알려 드립니다. 승인 후 3일 안에 요금을 내면 확정됩니다.</p>
          <dl class="kv" data-r-done></dl>
          <div class="done_act"><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_1/mypage/facility/myFacilityList.jsp">내 예약 내역 보기</a><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">다른 시설 보기</a></div>
        </div>
      </section>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
