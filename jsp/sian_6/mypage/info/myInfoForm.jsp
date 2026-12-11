<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 내 정보 수정 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>내 정보 수정 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/mypage/info/myInfoForm.js" defer></script>
</head>
<body data-page="my-info" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/course/myCourseList.jsp">내 강의실</a></li><li><span aria-current="page">내 정보 수정</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>내 정보 수정</h1>
          <p class="sub_desc">휴대전화 · 이메일 · 알림 설정을 바꿀 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="내 강의실 메뉴">
          <p class="snb_tit" aria-hidden="true">내 강의실</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/course/myCourseList.jsp">수강 현황<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/mypage/info/myInfoForm.jsp" aria-current="page">내 정보 수정<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <section class="lock" data-lock aria-labelledby="lock-tit">
          <h2 class="lock_tit" id="lock-tit">비밀번호를 한 번 더 입력해 주세요</h2>
          <p class="blk_desc">개인정보를 지키기 위해 확인합니다.</p>
          <form class="frm frm_inl look_one" id="lock-form" novalidate>
            <div class="frm_row"><label class="frm_lbl" for="lock-pw">비밀번호<span class="req" aria-hidden="true">*</span></label><div class="pw_wrap"><input class="input" id="lock-pw" type="password" required data-name="비밀번호" autocomplete="current-password"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_err" aria-live="polite"></p></div>
            <button class="btn btn_pri" type="submit">확인</button>
          </form>
        </section>
        <section class="card_frm" data-edit hidden aria-labelledby="edit-tit">
          <h2 class="blk_tit" id="edit-tit" tabindex="-1">회원 정보</h2>
          <form class="frm" id="me-form" novalidate>
            <div class="frm_two">
              <div class="frm_row"><label class="frm_lbl" for="me-id">아이디</label><input class="input" id="me-id" readonly></div>
              <div class="frm_row"><label class="frm_lbl" for="me-name">이름</label><input class="input" id="me-name" readonly aria-describedby="me-name-h"><p class="frm_help" id="me-name-h">이름이 바뀌었으면 본인인증을 다시 해 주세요.</p></div>
            </div>
            <div class="frm_row"><label class="frm_lbl" for="me-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><div class="frm_inl"><input class="input txt_num" id="me-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel"><button class="btn btn_line btn_sm" type="button" data-soon>본인인증</button></div><p class="frm_err" aria-live="polite"></p></div>
            <div class="frm_row"><label class="frm_lbl" for="me-mail">이메일<span class="req" aria-hidden="true">*</span></label><input class="input" id="me-mail" type="email" required data-name="이메일" data-check="email" autocomplete="email"><p class="frm_err" aria-live="polite"></p></div>
            <fieldset class="frm_row"><legend class="frm_lbl">거주 구분<span class="req" aria-hidden="true">*</span></legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="me-res" value="거주" required data-name="거주 구분" ><span class="chk_box"></span><span>한결시 거주</span></label><label class="chk chk_radio"><input type="radio" name="me-res" value="재직 · 재학" ><span class="chk_box"></span><span>한결시 재직 · 재학</span></label><label class="chk chk_radio"><input type="radio" name="me-res" value="그 외" ><span class="chk_box"></span><span>그 외</span></label></div><p class="frm_err" aria-live="polite"></p></fieldset>
            <fieldset class="frm_row"><legend class="frm_lbl">알림 받기</legend><div class="opts"><label class="chk"><input type="checkbox" name="me-noti" value="sms" checked ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>선정 · 수업 변경 문자</span></label><label class="chk"><input type="checkbox" name="me-noti" value="news" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>다음 학기 모집 소식</span></label></div><p class="frm_help">선정 결과 · 휴강 문자는 설정과 관계없이 보내 드립니다.</p></fieldset>
            <div class="frm_two">
              <div class="frm_row"><label class="frm_lbl" for="me-pw">새 비밀번호</label><div class="pw_wrap"><input class="input" id="me-pw" type="password" data-name="새 비밀번호" data-check="pw" autocomplete="new-password" aria-describedby="me-pw-h"><button class="pw_eye" type="button" aria-label="새 비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_help" id="me-pw-h">바꿀 때만 입력하세요. 영문 · 숫자 · 특수문자 9자 이상</p><p class="frm_err" aria-live="polite"></p></div>
              <div class="frm_row"><label class="frm_lbl" for="me-pw2">새 비밀번호 확인</label><div class="pw_wrap"><input class="input" id="me-pw2" type="password" data-name="새 비밀번호 확인" data-check="same:#me-pw" autocomplete="new-password"><button class="pw_eye" type="button" aria-label="새 비밀번호 확인 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_err" aria-live="polite"></p></div>
            </div>
          </form>
          <div class="frm_act"><button class="btn btn_line" type="button" data-reset>되돌리기</button><button class="btn btn_pri" type="submit" form="me-form">저장하기</button></div>
          <section class="leave" aria-labelledby="leave-tit">
            <div class="leave_txt"><h2 class="leave_tit" id="leave-tit">회원 탈퇴</h2><p>탈퇴하면 수강 기록과 수료증 재발급 정보가 지워지고, 진행 중인 신청도 모두 취소됩니다.</p></div>
            <button class="btn btn_dng" type="button" data-leave>회원 탈퇴</button>
          </section>
        </section>
      </div>
    </div>
  </main>
  <%@ include file="/jsp/sian_6/include/confirm.jsp" %>
  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
