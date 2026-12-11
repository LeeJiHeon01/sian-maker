<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 6 서브 · 아이디 · 비밀번호 찾기 — 머리(.sub_hero) · 옆 메뉴(.snb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_6/include/head.jsp" %>
  <title>아이디 · 비밀번호 찾기 | 한결 AI 교육센터</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_6/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_6/member/find/find.js" defer></script>
</head>
<body data-page="find" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_6/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_hero">
      <div class="inner sub_hd">
        <div class="sub_txt">
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_6/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/login/login.jsp">회원</a></li><li><span aria-current="page">아이디 · 비밀번호 찾기</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>아이디 · 비밀번호 찾기</h1>
          <p class="sub_desc">가입할 때 쓴 휴대전화로 찾을 수 있어요.</p>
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
          <ul class="snb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/login/login.jsp">로그인<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/join/joinForm.jsp">회원가입<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_6/member/find/find.jsp" aria-current="page">아이디 · 비밀번호 찾기<svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li></ul>
        </nav>
        <div class="snb_help">
          <p class="snb_htit">수강 상담</p>
          <a class="snb_tel txt_num" href="tel:031-555-0240">031-555-0240</a>
          <p>평일 09:00 – 21:00<br>토 09:00 – 13:00</p>
        </div>
      </div>
      <div class="sub_main">
        <div class="card_frm find">
          <div class="tabs tabs_pill" role="tablist" aria-label="찾을 것">
            <button class="tab" type="button" role="tab" id="tab-id" aria-controls="panel-id" aria-selected="true">아이디 찾기</button>
            <button class="tab" type="button" role="tab" id="tab-pw" aria-controls="panel-pw" aria-selected="false" tabindex="-1">비밀번호 찾기</button>
          </div>
          <div role="tabpanel" id="panel-id" aria-labelledby="tab-id" tabindex="0">
            <form class="frm" id="fi-form" novalidate>
              <div class="frm_row"><label class="frm_lbl" for="fi-name">이름<span class="req" aria-hidden="true">*</span></label><input class="input" id="fi-name" required data-name="이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
              <div class="frm_row"><label class="frm_lbl" for="fi-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="fi-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
              <button class="btn btn_pri" type="submit">아이디 찾기</button>
            </form>
            <p class="find_res" data-fi-res aria-live="polite" hidden></p>
          </div>
          <div role="tabpanel" id="panel-pw" aria-labelledby="tab-pw" tabindex="0" hidden>
            <form class="frm" id="fp-form" novalidate>
              <div class="frm_row"><label class="frm_lbl" for="fp-id">아이디<span class="req" aria-hidden="true">*</span></label><input class="input" id="fp-id" required data-name="아이디" autocomplete="username"><p class="frm_err" aria-live="polite"></p></div>
              <div class="frm_row"><label class="frm_lbl" for="fp-phone">휴대전화<span class="req" aria-hidden="true">*</span></label><input class="input txt_num" id="fp-phone" type="tel" required data-name="휴대전화" data-check="phone" autocomplete="tel" placeholder="010-1234-5678"><p class="frm_err" aria-live="polite"></p></div>
              <button class="btn btn_pri" type="submit">임시 비밀번호 받기</button>
            </form>
            <p class="find_res" data-fp-res aria-live="polite" hidden></p>
          </div>
        </div>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_6/include/footer.jsp" %>
</body>
</html>
