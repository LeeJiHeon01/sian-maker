<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 입주 상담 신청 창: 헤더 "입주 상담" 버튼 · 요금 카드 등 [data-open-consult] 가 여는 창.
     footer.jsp 에서 include 하므로 시안 8 모든 페이지에 들어간다. 동작: js/sian_8/ui.js initConsult --%>
<div class="modal" id="consult-modal" role="dialog" aria-modal="true" aria-labelledby="consult-title">
  <div class="mdl_card cs">
    <div class="cs_head">
      <h2 id="consult-title">입주 상담 신청</h2>
      <button class="icon_btn" type="button" data-modal-close aria-label="닫기"><svg viewBox="0 0 24 24" aria-hidden="true"><path d="M6 6l12 12M18 6L6 18" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg></button>
    </div>
    <form class="cs_form" id="consult-form" novalidate>
      <fieldset class="cs_plans">
        <legend class="fld_lbl">관심 있는 입주 형태</legend>
        <label><input type="radio" name="plan" value="오픈 데스크"><span>오픈 데스크</span></label>
        <label><input type="radio" name="plan" value="고정 데스크" checked><span>고정 데스크</span></label>
        <label><input type="radio" name="plan" value="독립 오피스"><span>독립 오피스</span></label>
      </fieldset>
      <div class="cs_row">
        <div class="fld" data-field="company">
          <label class="fld_lbl" for="c-company">회사 · 팀 이름 <b aria-hidden="true">*</b></label>
          <input class="input" id="c-company" name="company" autocomplete="organization" aria-describedby="c-company-err">
          <p class="fld_err" id="c-company-err" hidden></p>
        </div>
        <div class="fld" data-field="size">
          <label class="fld_lbl" for="c-size">인원</label>
          <select class="input" id="c-size" name="size"><option>1명</option><option selected>2~3명</option><option>4~6명</option><option>7명 이상</option></select>
        </div>
      </div>
      <div class="cs_row">
        <div class="fld" data-field="name">
          <label class="fld_lbl" for="c-name">담당자 <b aria-hidden="true">*</b></label>
          <input class="input" id="c-name" name="name" autocomplete="name" aria-describedby="c-name-err">
          <p class="fld_err" id="c-name-err" hidden></p>
        </div>
        <div class="fld" data-field="phone">
          <label class="fld_lbl" for="c-phone">연락처 <b aria-hidden="true">*</b></label>
          <input class="input" id="c-phone" name="phone" type="tel" inputmode="numeric" placeholder="010-0000-0000" autocomplete="tel" aria-describedby="c-phone-err">
          <p class="fld_err" id="c-phone-err" hidden></p>
        </div>
      </div>
      <label class="chk" data-field="agree"><input type="checkbox" name="agree" aria-describedby="c-agree-err"><span>개인정보 수집 · 이용에 동의합니다 (필수)</span></label>
      <p class="fld_err" id="c-agree-err" hidden></p>
      <button class="btn_lf cs_sbm" type="submit">상담 신청하기</button>
    </form>
    <div class="cs_done" hidden>
      <svg viewBox="0 0 64 64" aria-hidden="true"><circle cx="32" cy="32" r="30" fill="#f5c04a"/><path d="M20 33l8 8 16-18" fill="none" stroke="#23201c" stroke-width="4.5" stroke-linecap="round" stroke-linejoin="round"/></svg>
      <h3>상담 신청을 받았어요</h3>
      <p data-done-text></p>
      <button class="btn_lf btn_lf_gh" type="button" data-modal-close>확인</button>
    </div>
  </div>
</div>
