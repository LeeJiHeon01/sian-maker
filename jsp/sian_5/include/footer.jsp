<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 5 푸터 — 움직이지 않는 파트너 칸 표(data-org-static) + 파란 바로가기 띠 + 그래파이트 4열.
     파트너 · 회사 정보는 모두 가상. --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="org_head">
    <h2 class="org_tit" id="org-tit"><span class="txt_mono">PARTNERS</span>소재 · 장비 파트너</h2>
    <p>표시된 브랜드 소재는 견적 시 지정할 수 있어요.</p>
  </div>
  <ul class="org_grid">
      <li><a href="#" data-soon><b>NOVA FILAMENT</b><span>PLA · PETG 소재</span></a></li>
      <li><a href="#" data-soon><b>MERIDIAN CNC</b><span>5축 가공기</span></a></li>
      <li><a href="#" data-soon><b>ORBIT RESIN</b><span>광경화 레진</span></a></li>
      <li><a href="#" data-soon><b>KESTREL METAL</b><span>금속 분말</span></a></li>
      <li><a href="#" data-soon><b>HALO SCAN</b><span>3D 스캐너</span></a></li>
      <li><a href="#" data-soon><b>PIVOT TOOLING</b><span>지그 · 공구</span></a></li>
      <li><a href="#" data-soon><b>LUMEN CURE</b><span>후경화 장비</span></a></li>
      <li><a href="#" data-soon><b>ATLAS STOCK</b><span>알루미늄 원자재</span></a></li>
  </ul>
</section>

<nav class="ft_bar" aria-label="바로가기">
  <ul>
    <li><a href="#quote">견적 계산기 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
    <li><a href="#upload">도면 업로드 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
    <li><a href="#" data-soon>납기 조회 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
    <li><a href="#" data-soon>자료실 <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M3 8h10M9 4l4 4-4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></a></li>
  </ul>
</nav>

<footer class="ft">
  <div class="inner">
    <div class="ft_cols">
      <div class="ft_co">
        <p class="logo">
          <svg class="logo_mark" viewBox="0 0 30 30" aria-hidden="true"><path d="M15 2l11 6.5v13L15 28 4 21.5v-13z" fill="none" stroke="#fff" stroke-width="2.2" stroke-linejoin="round"/><path d="M4 8.5L15 15l11-6.5M15 15v13" fill="none" stroke="#fff" stroke-width="2.2" stroke-linejoin="round"/><path d="M15 15l11-6.5v13L15 28z" fill="#ff6a13"/></svg>
          <span class="logo_name">PROTO<span>LAB</span></span>
        </p>
        <dl class="ft_dl">
          <div><dt>상호</dt><dd>(주)프로토랩한결 · 대표 홍길동</dd></div>
          <div><dt>사업자</dt><dd class="txt_mono">502-00-00000</dd></div>
          <div><dt>주소</dt><dd>한결시 동구 메이커로 58</dd></div>
          <div><dt>연락</dt><dd><span class="txt_mono">070-0000-4664</span> · hello@protolab.example</dd></div>
        </dl>
      </div>
      <div><h2>SERVICE</h2><ul><li><a href="#quote">즉시 견적</a></li><li><a href="#process">공정 비교</a></li><li><a href="#cases">제작 사례</a></li></ul></div>
      <div><h2>STORE</h2><ul><li><a href="#store">3D 프린터</a></li><li><a href="#" data-soon>소재 · 부품</a></li><li><a href="#" data-soon>자료실</a></li></ul></div>
      <div><h2>POLICY</h2><ul><li><a href="#" data-soon>이용약관</a></li><li><a class="is_bold" href="#" data-soon>개인정보처리방침</a></li></ul></div>
    </div>
    <div class="ft_btm">
      <p>© 2026 PROTOLAB · 화면 시안이며 회사명과 정보는 모두 가상입니다.</p>
      <p class="txt_mono">MON–FRI 09:00–18:00 · SAT 10:00–14:00</p>
    </div>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M12 19V6M6.5 11.5L12 6l5.5 5.5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span class="txt_mono">TOP</span><span class="blind"> 맨 위로</span>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>05</b>
</a>
</nav>
