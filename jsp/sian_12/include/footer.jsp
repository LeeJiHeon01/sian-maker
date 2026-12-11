<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 12 푸터 — 협력기관: 왼쪽 큰 제목 + 오른쪽 슬라이드(01 / 06 · 화살표, Kit.initSliders 'orgs'), 둥근 상자 로고.
     (data-org-static: core.js 롤링을 쓰지 않음)
     푸터: 짙은 초록. 왼쪽 큰 대표 전화 · 기관 정보, 오른쪽 SNS 알약 · 관련 사이트 펼침 목록(js/sian_12/ui.js), 아래 정책 링크 줄.
     기관 · 연락처는 모두 가상. --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="inner org_in">
    <div class="org_head">
      <h2 class="org_tit" id="org-tit">함께하는<br>협력기관</h2>
      <div class="sl_ctrl" data-target="org-rail">
        <button class="arw_btn" type="button" data-prev aria-label="이전 기관"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M14 9H4M8 4.5L3.5 9 8 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        <p class="sl_cnt" aria-hidden="true"><b data-current>01</b><span data-total>01</span></p>
        <button class="arw_btn" type="button" data-next aria-label="다음 기관"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M4 9h10M10 4.5L14.5 9 10 13.5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
      </div>
    </div>
    <div class="slider org_sl" id="org-rail" data-list="orgs" data-pager="none" aria-label="협력기관 목록" aria-busy="true">
      <div class="swiper"><div class="swiper-wrapper"></div></div>
    </div>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <div class="ft_top">
      <div class="ft_call">
        <p class="ft_name">온누리청년정책센터</p>
        <a class="ft_tel txt_num" href="tel:1577-0000">1577-0000</a>
        <p class="ft_hour">평일 09:00–18:00 · 점심 12–13시 · 청년공간 평일 22시, 토 18시까지</p>
      </div>
      <div class="ft_side">
        <ul class="sns" aria-label="센터 SNS">
          <li><a class="sns_pill" href="#" data-soon>
            <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="4" y="4" width="16" height="16" rx="4.5" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="12" cy="12" r="3.6" fill="none" stroke="currentColor" stroke-width="1.8"/><circle cx="16.8" cy="7.2" r="1.1" fill="currentColor"/></svg>인스타그램</a></li>
          <li><a class="sns_pill" href="#" data-soon>
            <svg viewBox="0 0 24 24" aria-hidden="true"><rect x="3" y="6" width="18" height="12" rx="3.5" fill="none" stroke="currentColor" stroke-width="1.8"/><path d="M10.5 9.5v5l4.2-2.5z" fill="currentColor"/></svg>유튜브</a></li>
          <li><a class="sns_pill" href="#" data-soon>
            <svg viewBox="0 0 24 24" aria-hidden="true"><path d="M5 4.5h9.5L19 9v10.5H5z" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linejoin="round"/><path d="M8.5 11h7M8.5 14.5h5" stroke="currentColor" stroke-width="1.8" stroke-linecap="round"/></svg>블로그</a></li>
        </ul>
        <div class="fsite">
          <button class="fsite_btn" type="button" aria-expanded="false" aria-controls="fsite-list" data-fsite>
            관련 사이트 바로가기
            <svg viewBox="0 0 16 16" aria-hidden="true"><path d="M4 10l4-4 4 4" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
          </button>
          <div class="fsite_pn" id="fsite-list">
            <ul>
              <li><a href="#" data-soon>온누리시청</a></li>
              <li><a href="#" data-soon>온누리 청년 일자리 포털</a></li>
              <li><a href="#" data-soon>온누리 청년 주거 안내</a></li>
              <li><a href="#" data-soon>온누리시 평생학습관</a></li>
            </ul>
          </div>
        </div>
      </div>
    </div>
    <dl class="ft_dl">
      <div><dt>주소</dt><dd>(41920) 온누리시 중구 청년대로 120, 온누리청년허브 3층</dd></div>
      <div><dt>팩스</dt><dd class="txt_num">053-000-1201</dd></div>
      <div><dt>이메일</dt><dd>youth@onnuri.example</dd></div>
      <div><dt>센터장</dt><dd>한도윤</dd></div>
    </dl>
    <div class="ft_btm">
      <ul class="ft_links">
        <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a href="#" data-soon>이메일무단수집거부</a></li>
        <li><a href="#" data-soon>오시는 길</a></li>
      </ul>
      <p class="ft_copy">© 2026 Onnuri Youth Policy Center. 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
    </div>
  </div>
</footer>

<button class="to_top" type="button" aria-label="맨 위로">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14.5V3.5M4 8.5l5-5 5 5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>12</b>
</a>
</nav>
