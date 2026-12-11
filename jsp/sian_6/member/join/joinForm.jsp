<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 회원가입 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>회원가입 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/member/join/joinForm.js" defer></script>
</head>
<body data-page="join" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/login/login.jsp">회원</a></li><li><span aria-current="page">회원가입</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>회원가입</h1>
          <p class="sub_desc">가입하면 신청할 때마다 정보를 다시 쓰지 않아도 되고, 수료증을 언제든 받을 수 있어요.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>

    <div class="inner sub_wrap">
      <div class="snb">
        <nav class="snb_box" aria-label="회원 메뉴">
          <p class="snb_tit" aria-hidden="true">회원</p>
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/login/login.jsp">로그인<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/join/joinForm.jsp" aria-current="page">회원가입<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/find/find.jsp">아이디 · 비밀번호 찾기<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="card_frm" data-step-root>
          <ol class="stp" aria-label="가입 단계"><li aria-current="step">약관 동의</li><li>정보 입력</li><li>가입 완료</li></ol>
          <section data-step="1" aria-labelledby="j1">
            <h2 class="blk_tit" id="j1" tabindex="-1">약관에 동의해 주세요</h2>
            <form id="j1-form" novalidate><div class="agree" data-agree-box><div class="agree_all"><label class="chk"><input type="checkbox" data-agree-all ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span>모두 동의합니다 (선택 항목 포함)</span></label></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="jag-terms" data-agree required data-name="이용약관" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 이용약관</span></label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="jag-terms-t">내용 보기</button></div><div class="agree_txt" id="jag-terms-t" inert><div>제1조(목적) 이 약관은 한결 AI 교육센터(이하 "센터")가 제공하는 수강 신청 · 내 강의실 서비스의 이용 조건을 정합니다. 제2조(회원 가입) 회원 가입은 이 약관에 동의하고 신청서를 내면 이루어집니다. 제3조(수강) 회원은 센터가 정한 기간 안에 과정을 신청할 수 있으며, 다른 사람에게 자리를 넘길 수 없습니다.</div></div><p class="frm_err" aria-live="polite"></p></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="jag-priv" data-agree required data-name="개인정보 수집 · 이용" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 개인정보 수집 · 이용</span></label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="jag-priv-t">내용 보기</button></div><div class="agree_txt" id="jag-priv-t" inert><div>모으는 항목: 아이디, 비밀번호, 이름, 생년월일, 휴대전화, 이메일. 쓰는 곳: 회원 확인, 수강생 선정 · 안내, 출석 · 수료 관리. 보관 기간: 탈퇴할 때까지 (수료 기록은 5년).</div></div><p class="frm_err" aria-live="polite"></p></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="jag-age" data-agree required data-name="만 14세 이상입니다" ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em>[필수]</em> 만 14세 이상입니다</span></label></div><p class="frm_err" aria-live="polite"></p></div><div class="agree_row"><div class="agree_hd"><label class="chk"><input type="checkbox" id="jag-mkt" data-agree  ><span class="chk_box"><svg viewBox="0 0 14 14" aria-hidden="true"><path d="M3 7.5l2.5 2.5L11 4.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg></span><span><em class="is_opt">[선택]</em> 다음 학기 모집 소식 받기</span></label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="jag-mkt-t">내용 보기</button></div><div class="agree_txt" id="jag-mkt-t" inert><div>모집 · 행사 소식을 문자와 메일로 보내 드립니다. 언제든 내 정보 수정에서 끌 수 있어요.</div></div><p class="frm_err" aria-live="polite"></p></div></div></form>
            <div class="frm_act"><button class="btn btn_pri" type="submit" form="j1-form">다음</button></div>
          </section>
          <section data-step="2" hidden aria-labelledby="j2">
            <h2 class="blk_tit" id="j2" tabindex="-1">회원 정보</h2>
            <form class="frm" id="j2-form" novalidate>
              <div class="frm_row"><label class="frm_lbl" for="j-id">아이디<span class="req" aria-hidden="true">*</span></label><div class="frm_inl"><input class="input" id="j-id" required data-name="아이디" data-check="id" autocomplete="username" autocapitalize="off" aria-describedby="j-id-h"><button class="btn btn_line btn_sm" type="button" data-dup>중복 확인</button></div><p class="frm_help" id="j-id-h" data-dup-msg>영문 소문자로 시작하는 5–16자</p><p class="frm_err" aria-live="polite"></p></div>
              <div class="frm_two">
                <div class="frm_row"><label class="frm_lbl" for="j-pw">비밀번호<span class="req" aria-hidden="true">*</span></label><div class="pw_wrap"><input class="input" id="j-pw" type="password" required data-name="비밀번호" data-check="pw" autocomplete="new-password" aria-describedby="j-pw-h"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_help" id="j-pw-h">영문 · 숫자 · 특수문자 9자 이상</p><p class="frm_err" aria-live="polite"></p></div>
                <div class="frm_row"><label class="frm_lbl" for="j-pw2">비밀번호 확인<span class="req" aria-hidden="true">*</span></label><div class="pw_wrap"><input class="input" id="j-pw2" type="password" required data-name="비밀번호 확인" data-check="same:#j-pw" autocomplete="new-password"><button class="pw_eye" type="button" aria-label="비밀번호 확인 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div><p class="frm_err" aria-live="polite"></p></div>
              </div>
              <div class="pw_meter" data-meter aria-live="polite"><span></span><span></span><span></span><b>비밀번호 세기</b></div>
              <div class="frm_two">
                <div class="frm_row"><label class="frm_lbl" for="j-name">이름<span class="req" aria-hidden="true">*</span></label><input class="input" id="j-name" required data-name="이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
                <div class="frm_row"><label class="frm_lbl" for="j-birth">생년월일<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="j-birth" required data-name="생년월일" placeholder="1985-07-21" inputmode="numeric"><p class="frm_err" aria-live="polite"></p></div>
              </div>
              <div class="frm_two">
                <div class="frm_row"><label class="frm_lbl" for="j-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="j-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
                <div class="frm_row"><label class="frm_lbl" for="j-mail">이메일</label><input class="input" id="j-mail" type="email" data-check="email" autocomplete="email"><p class="frm_err" aria-live="polite"></p></div>
              </div>
              <fieldset class="frm_row"><legend class="frm_lbl">거주 구분<span class="req" aria-hidden="true">*</span></legend><div class="opts"><label class="chk chk_radio"><input type="radio" name="j-res" value="거주" required data-name="거주 구분" ><span class="chk_box"></span><span>한결시 거주</span></label><label class="chk chk_radio"><input type="radio" name="j-res" value="재직 · 재학" ><span class="chk_box"></span><span>한결시 재직 · 재학</span></label><label class="chk chk_radio"><input type="radio" name="j-res" value="그 외" ><span class="chk_box"></span><span>그 외</span></label></div><p class="frm_err" aria-live="polite"></p></fieldset>
            </form>
            <div class="frm_act"><button class="btn btn_line" type="button" data-prev>이전</button><button class="btn btn_pri" type="submit" form="j2-form">가입하기</button></div>
          </section>
          <section class="done" data-step="3" hidden aria-labelledby="j3">
            <span class="apd_icon" aria-hidden="true"><svg viewBox="0 0 48 48"><circle cx="24" cy="24" r="22"/><path d="M14 24.5l7 7 13-14" fill="none" stroke-width="3.4" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
            <h2 class="done_tit" id="j3" tabindex="-1">가입을 마쳤어요</h2>
            <p class="done_desc" data-j-done></p>
            <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_6/course/course/courseList.jsp">과정 둘러보기</a><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_6/member/login/login.jsp">로그인</a></div>
          </section>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
