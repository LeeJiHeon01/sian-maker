<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 1 서브 · 회원가입 — 머리(.sub_top) · 2단계 메뉴(.lnb) 틀은 모든 서브 화면이 같다. 틀을 바꾸면 전부 같이 바꾼다 --%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <%@ include file="/jsp/sian_1/include/head.jsp" %>
  <title>회원가입 | 한결시민지원원</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/sub.css">
  <script src="${pageContext.request.contextPath}/js/sian_1/member/join/joinForm.js" defer></script>
</head>
<body data-page="join" data-ctx="${pageContext.request.contextPath}">
  <%@ include file="/jsp/sian_1/include/header.jsp" %>

  <main id="main" class="sub">
    <div class="sub_top">
      <div class="inner sub_hd">
        <div>
          <nav class="crumb" aria-label="현재 위치"><ol><li><a href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp"><svg viewBox="0 0 16 16" aria-hidden="true"><path d="M2.5 7.5L8 3l5.5 4.5V13H10V9.5H6V13H2.5z" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round"/></svg><span class="blind">홈</span></a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp">회원</a></li><li><span aria-current="page">회원가입</span></li></ol></nav>
          <h1 class="sub_tit" data-sub-tit>회원가입</h1>
          <p class="sub_desc">개인 · 단체 모두 가입할 수 있어요. 가입하면 바로 예약할 수 있습니다.</p>
        </div>
        <div class="sub_util">
          <button type="button" data-sub="print" aria-label="이 화면 인쇄"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M7 9V3.5h10V9M7 17.5H4.5v-7A1.5 1.5 0 016 9h12a1.5 1.5 0 011.5 1.5v7H17M7 14.5h10v6H7z" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linejoin="round"/></svg></button>
          <button type="button" data-sub="copy" aria-label="이 화면 주소 복사"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M10 14a4 4 0 005.7 0l3-3a4 4 0 00-5.7-5.7l-1 1M14 10a4 4 0 00-5.7 0l-3 3a4 4 0 005.7 5.7l1-1" fill="none" stroke="currentColor" stroke-width="1.7" stroke-linecap="round"/></svg></button>
        </div>
      </div>
    </div>
    <nav class="lnb" aria-label="회원 메뉴"><div class="inner"><ul class="lnb_list"><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp">로그인</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/join/joinForm.jsp" aria-current="page">회원가입</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_1/member/find/find.jsp">아이디 · 비밀번호 찾기</a></li></ul></div></nav>

    <div class="inner sub_body">
      <div class="auth_wide">
      <ol class="steps" aria-label="가입 단계" data-steps>
        <li class="step" aria-current="step">약관 동의</li>
        <li class="step">정보 입력</li>
        <li class="step">가입 완료</li>
      </ol>

      <section data-step="1" aria-labelledby="j1-tit">
        <h2 class="blk_tit" id="j1-tit">약관 동의</h2>
        <form id="j1-form" novalidate>
          <div class="agree" data-agree-box>
            <div class="agree_all"><label class="chk"><input type="checkbox" data-agree-all><i aria-hidden="true"></i>모두 동의합니다 (선택 항목 포함)</label></div>
            <div class="agree_row">
              <div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-terms" data-agree required data-name="이용약관"><i aria-hidden="true"></i><em>[필수]</em> 이용약관</label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="ag-terms-t">내용 보기</button></div>
              <div class="agree_txt" id="ag-terms-t" inert><div>제1조(목적) 이 약관은 한결시민지원원(이하 "기관")이 제공하는 시설 · 장비 예약 서비스의 이용 조건과 절차, 기관과 회원의 권리 · 의무를 정합니다. 제2조(회원 가입) 회원 가입은 이 약관에 동의하고 가입 신청서를 낸 뒤 기관이 승낙하면 이루어집니다. 제3조(예약) 회원은 기관이 정한 기간 안에 시설 · 장비를 예약할 수 있으며, 다른 사람에게 예약을 넘길 수 없습니다.</div></div>
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="agree_row">
              <div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-priv" data-agree required data-name="개인정보 수집 · 이용"><i aria-hidden="true"></i><em>[필수]</em> 개인정보 수집 · 이용</label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="ag-priv-t">내용 보기</button></div>
              <div class="agree_txt" id="ag-priv-t" inert><div>모으는 항목: 아이디, 비밀번호, 이름, 휴대폰 번호, 이메일. 쓰는 곳: 회원 확인, 예약 승인 · 취소 안내, 민원 처리. 보관 기간: 탈퇴할 때까지 (관계 법령에 따라 보관해야 하는 정보는 그 기간까지). 동의하지 않을 수 있으며, 이 경우 회원 가입이 되지 않습니다.</div></div>
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="agree_row">
              <div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-age" data-agree required data-name="만 14세 이상입니다"><i aria-hidden="true"></i><em>[필수]</em> 만 14세 이상입니다</label></div>
              
              <p class="frm_err" aria-live="polite"></p>
            </div>
            <div class="agree_row">
              <div class="agree_hd"><label class="chk"><input type="checkbox" id="ag-mkt" data-agree><i aria-hidden="true"></i><em class="is_opt">[선택]</em> 교육 · 행사 소식 받기</label><button class="btn btn_sm btn_line" type="button" data-agree-view aria-expanded="false" aria-controls="ag-mkt-t">내용 보기</button></div>
              <div class="agree_txt" id="ag-mkt-t" inert><div>교육 모집 · 행사 소식을 문자와 메일로 보내 드립니다. 동의하지 않아도 가입할 수 있고, 언제든 내 정보 수정에서 끌 수 있습니다.</div></div>
              <p class="frm_err" aria-live="polite"></p>
            </div>
          </div>
          <div class="frm_act"><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">취소</a><button class="btn btn_pri" type="submit">다음</button></div>
        </form>
      </section>

      <section data-step="2" aria-labelledby="j2-tit" hidden>
        <h2 class="blk_tit" id="j2-tit">정보 입력</h2>
        <p class="blk_sub"><span class="req" aria-hidden="true">*</span> 표시는 꼭 적어야 하는 항목입니다.</p>
        <form class="frm" id="j2-form" novalidate>
          <div class="frm_row">
            <p class="frm_lbl" id="j-type-l">회원 구분<span class="req" aria-hidden="true">*</span></p>
            <div class="frm_ctl"><div class="opts" role="radiogroup" aria-labelledby="j-type-l">
              <label class="rdo"><input type="radio" name="jtype" value="me" checked><i aria-hidden="true"></i>개인 회원</label>
              <label class="rdo"><input type="radio" name="jtype" value="org"><i aria-hidden="true"></i>단체 회원</label>
            </div></div>
          </div>
          <div class="frm_row" data-org-row hidden>
            <label class="frm_lbl" for="j-org">단체 이름<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="j-org" required data-name="단체 이름" autocomplete="organization"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-id">아이디<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><div class="frm_inl"><input class="input" id="j-id" required data-name="아이디" data-check="id" autocomplete="username" autocapitalize="off" aria-describedby="j-id-h"><button class="btn btn_line btn_sm" type="button" data-dup>중복 확인</button></div>
              <p class="frm_help" id="j-id-h">영문 소문자로 시작하는 5–16자 (영문 소문자 · 숫자 · _)</p><p class="frm_err" aria-live="polite"></p><p class="frm_help txt_ok" data-dup-ok aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-pw">비밀번호<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl">
              <div class="pw_wrap"><input class="input" id="j-pw" type="password" required data-name="비밀번호" data-check="pw" autocomplete="new-password" aria-describedby="j-pw-h"><button class="pw_eye" type="button" aria-label="비밀번호 보기" aria-pressed="false"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M2.5 12S6 5.5 12 5.5 21.5 12 21.5 12 18 18.5 12 18.5 2.5 12 2.5 12z" fill="none" stroke="currentColor" stroke-width="1.7"/><circle cx="12" cy="12" r="3" fill="none" stroke="currentColor" stroke-width="1.7"/></svg></button></div>
              <div class="pw_meter" data-meter aria-hidden="true"><i></i><i></i><i></i></div>
              <p class="frm_help" id="j-pw-h">영문 · 숫자 · 특수문자를 섞어 9자 이상. <span data-meter-txt aria-live="polite"></span></p>
              <p class="frm_err" aria-live="polite"></p>
            </div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-pw2">비밀번호 확인<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="j-pw2" type="password" required data-name="비밀번호 확인" data-check="same:#j-pw" autocomplete="new-password"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-name">이름<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="j-name" required data-name="이름" autocomplete="name"><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-phone">휴대폰<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><div class="frm_inl"><input class="input" id="j-phone" type="tel" required data-name="휴대폰 번호" data-check="phone" autocomplete="tel" placeholder="010-0000-0000"><button class="btn btn_line btn_sm" type="button" data-soon>인증번호 받기</button></div><p class="frm_err" aria-live="polite"></p></div>
          </div>
          <div class="frm_row">
            <label class="frm_lbl" for="j-mail">이메일<span class="req" aria-hidden="true">*</span></label>
            <div class="frm_ctl"><input class="input" id="j-mail" type="email" required data-name="이메일" data-check="email" autocomplete="email" placeholder="name@example.com"><p class="frm_err" aria-live="polite"></p></div>
          </div>
        </form>
        <div class="frm_act"><button class="btn btn_line" type="button" data-prev>이전</button><button class="btn btn_pri" type="submit" form="j2-form">가입하기</button></div>
      </section>

      <section data-step="3" aria-labelledby="j3-tit" hidden>
        <div class="done">
          <span class="done_ic"><svg viewBox="0 0 36 36" aria-hidden="true"><path d="M9 18.5l6 6L27 12" fill="none" stroke="currentColor" stroke-width="3.2" stroke-linecap="round" stroke-linejoin="round"/></svg></span>
          <h2 class="done_tit" id="j3-tit" tabindex="-1">가입을 마쳤어요</h2>
          <p data-j-done>이제 시설과 장비를 예약할 수 있어요.</p>
          <div class="done_act"><a class="btn btn_pri" href="${pageContext.request.contextPath}/jsp/sian_1/member/login/login.jsp">로그인하기</a><a class="btn btn_line" href="${pageContext.request.contextPath}/jsp/sian_1/reserve/facility/facilityList.jsp">시설 둘러보기</a></div>
        </div>
      </section>
      </div>
    </div>
  </main>

  <%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
