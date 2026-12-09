<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 공통 유틸 견본 (css/common/utilities.css). 각 시안 ui.jsp 에서 include → 그 시안 색으로 보인다. --%>
<section class="uic_sec" id="u-color" aria-labelledby="u-color-t">
  <div class="uic_lbl"><h2 id="u-color-t">글자 색 · 배경</h2><code>css/common/utilities.css</code></div>
  <div class="uic_swts">
    <div class="uic_swt"><i class="txt_main" aria-hidden="true"></i><b>대표색</b><span>.txt_main</span></div>
    <div class="uic_swt"><i class="txt_point" aria-hidden="true"></i><b>강조색</b><span>.txt_point</span></div>
    <div class="uic_swt"><i class="txt_ink" aria-hidden="true"></i><b>본문</b><span>.txt_ink</span></div>
    <div class="uic_swt"><i class="txt_sub" aria-hidden="true"></i><b>보조</b><span>.txt_sub</span></div>
    <div class="uic_swt"><i class="txt_mute" aria-hidden="true"></i><b>흐린 글</b><span>.txt_mute</span></div>
    <div class="uic_swt"><i class="txt_ok" aria-hidden="true"></i><b>완료 · 가능</b><span>.txt_ok</span></div>
    <div class="uic_swt"><i class="txt_warn" aria-hidden="true"></i><b>임박 · 주의</b><span>.txt_warn</span></div>
    <div class="uic_swt"><i class="txt_err" aria-hidden="true"></i><b>오류 · 마감</b><span>.txt_err</span></div>
    <div class="uic_swt bg_soft"><b>연한 배경</b><span>.bg_soft</span></div>
    <div class="uic_swt bg_tint"><b>대표색 옅게</b><span>.bg_tint</span></div>
    <div class="uic_swt bg_main"><b>대표색 배경</b><span>.bg_main</span></div>
  </div>
  <code class="uic_code">&lt;p class="txt_err fw_bold"&gt;필수 항목을 입력해 주세요&lt;/p&gt;   &lt;span class="txt_mute fs_cap"&gt;2026.11.22&lt;/span&gt;</code>
</section>

<section class="uic_sec" id="u-type" aria-labelledby="u-type-t">
  <div class="uic_lbl"><h2 id="u-type-t">글자 크기</h2><code>.fs_disp ~ .fs_cap</code></div>
  <div class="uic_type">
    <p class="fs_h1">제목 1 <span>.fs_h1</span></p>
    <p class="fs_h2">제목 2 <span>.fs_h2</span></p>
    <p class="fs_h3">제목 3 <span>.fs_h3</span></p>
    <p class="fs_title">카드 제목 <span>.fs_title</span></p>
    <p class="fs_lg">본문 크게 — 안내 문단에 씁니다. <span>.fs_lg</span></p>
    <p class="fs_md">본문 — 기본 크기입니다. <span>.fs_md</span></p>
    <p class="fs_sm txt_sub">본문 작게 — 표 · 목록 보조 글. <span>.fs_sm</span></p>
    <p class="fs_cap txt_mute">캡션 — 날짜, 출처 <span>.fs_cap</span></p>
  </div>
  <p class="uic_note">그 밖에: <b>fw_</b>(굵기) · <b>ta_</b>(정렬) · <b>mt_ / mb_ / gap_</b>(간격 8 · 16 · 24 · 32) · <b>d_flex · ai_center · jc_btw</b> · <b>ellipsis · clamp_2</b>(말줄임) · <b>rt_16x9 · rt_4x3</b>(사진 비율) · <b>hide_mo · hide_pc</b> · <b>blind</b></p>
</section>
