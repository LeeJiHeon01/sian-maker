<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 서브 · 내 정보 수정 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_5/include/head.jsp" %>
  <title>내 정보 수정 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_5/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_5/mypage/info/myInfoForm.js" defer></script>
</head>
<body data-page="my-info" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_5/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_5/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp">마이페이지</a></li><li><span aria-current="page">내 정보 수정</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>내 정보 수정</h1>
          <p class="sub_desc">연락처 · 알림 수신 · 비밀번호를 바꿀 수 있습니다. 개인정보 보호를 위해 비밀번호를 한 번 더 확인합니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="마이페이지 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/facility/myFacilityList.jsp">시설 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/equipment/myEquipmentList.jsp">장비 예약 내역</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_5/mypage/info/myInfoForm.jsp" aria-current="page">내 정보 수정</a></li></ul></div></nav>

    <div class="inner sub_body">
      <section class="auth" data-lock aria-labelledby="lock-tit">
        <form class="auth_box" id="lock-form" novalidate>
          <h2 class="blk_tit mb_0" id="lock-tit">비밀번호 다시 확인</h2>
          <p class="frm_help">아이디 <b class="txt_ink" data-me-id></b>의 비밀번호를 입력해 주세요. (시안: 아무 값이나 입력)</p>
          <div class="fld">
            <label class="fld_lbl" for="lock-pw">비밀번호</label>
            <div class="pw_wrap"><input class="input" id="lock-pw" type="password" required data-name="비밀번호" autocomplete="current-password"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div>
            <p class="frm_err" aria-live="polite"></p>
          </div>
          <button class="btn btn_pri" type="submit">확인</button>
        </form>
      </section>

      <section data-edit hidden aria-labelledby="edit-tit">
        <h2 class="blk_tit" id="edit-tit" tabindex="-1">회원 정보</h2>
        <form class="frm" id="me-form" novalidate>
          <div class="frm_row"><label class="frm_lbl" for="me-id">아이디</label><div class="frm_ctl"><input class="input" id="me-id" readonly></div></div>
          <div class="frm_row"><label class="frm_lbl" for="me-name">이름</label><div class="frm_ctl"><input class="input" id="me-name" readonly><p class="frm_help">이름이 바뀌었으면 본인인증을 다시 해 주세요.</p></div></div>
          <div class="frm_row">
            <label class="frm_lbl" for="me-phone">휴대폰<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><div class="frm_inl"><input class="input" id="me-phone" type="tel" required data-name="휴대폰 번호" data-check="phone" autocomplete="tel"><button class="btn btn_line btn_sm" type="button" data-soon>본인인증</button></div><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="me-mail">이메일<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="me-mail" type="email" required data-name="이메일" data-check="email" autocomplete="email"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <p class="frm_lbl">알림 받기</p>
            <div class="frm_ctl"><div class="opts">
              <label class="chk"><input type="checkbox" checked><i aria-hidden="true"></i>예약 · 대여 알림 문자</label>
              <label class="chk"><input type="checkbox"><i aria-hidden="true"></i>교육 · 행사 소식 메일</label>
            </div><p class="frm_help">예약 승인 · 취소 문자는 설정과 관계없이 보내 드립니다.</p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="me-pw">새 비밀번호</label>
            <div class="frm_ctl">
              <div class="pw_wrap"><input class="input" id="me-pw" type="password" data-name="새 비밀번호" data-check="pw" autocomplete="new-password" aria-describedby="me-pw-h"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div>
              <p class="frm_help" id="me-pw-h">바꿀 때만 입력하세요. 영문 · 숫자 · 특수문자를 섞어 9자 이상.</p>
              <p class="frm_err" aria-live="polite"></p>
            </div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="me-pw2">새 비밀번호 확인</label>
            <div class="frm_ctl"><input class="input" id="me-pw2" type="password" data-name="새 비밀번호 확인" data-check="same:#me-pw" autocomplete="new-password"><p class="frm_err" aria-live="polite"></p></div>
          </div>
        </form>
        <div class="frm_act"><button class="btn btn_line" type="button" data-reset>되돌리기</button><button class="btn btn_pri" type="submit" form="me-form">저장하기</button></div>
        <section class="leave" aria-labelledby="leave-tit">
          <div class="leave_txt"><h2 class="leave_tit" id="leave-tit">회원 탈퇴</h2><p>탈퇴하면 예약 내역과 알림이 모두 지워지고 같은 아이디로 다시 가입할 수 없습니다.</p></div>
          <button class="btn btn_dng" type="button" data-leave>회원 탈퇴</button>
        </section>
      </section>
    </div>
  </main>
  <%@ include file="/jsp/sian_5/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_5/include/footer.jsp" %>
</body>
</html>
