<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 10 푸터 — 관련기관: 왼쪽 제목 + 알약 하나에 묶은 ‹ ❚❚ › , 둥근 흰 칸 로고가 3초마다 넘어감 (Kit.initSliders 'orgs' + UI.initOrgAuto).
     (data-org-static: core.js 롤링을 쓰지 않음)
     푸터: 윗모서리가 둥근 짙은 청록 판. 왼쪽 큰 대표 전화 · 운영 시간, 오른쪽 주소 상자, 아래 정책 링크, 오른쪽 끝 계단 장식.
     맨 위로 = 세로로 긴 알약 (화살표 + TOP). 기관 · 연락처는 모두 가상. --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="inner org_in">
    <div class="org_head">
      <h2 class="org_tit" id="org-tit">관련기관</h2>
      <div class="org_ctrl sl_ctrl" data-target="org-rail">
        <button class="org_b" type="button" data-prev aria-label="이전 기관"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
        <button class="org_b" type="button" data-org-toggle aria-label="자동 넘김 정지" aria-pressed="false">
          <svg class="ic_pause" viewBox="0 0 18 18" aria-hidden="true"><path d="M6.5 4.5v9M11.5 4.5v9" stroke="currentColor" stroke-width="2" stroke-linecap="round"/></svg>
          <svg class="ic_play" viewBox="0 0 18 18" aria-hidden="true"><path d="M6 4v10l8-5z" fill="currentColor"/></svg>
        </button>
        <button class="org_b" type="button" data-next aria-label="다음 기관"><svg viewBox="0 0 18 18" aria-hidden="true"><path d="M7 4l5 5-5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg></button>
      </div>
    </div>
    <div class="slider org_sl" id="org-rail" data-list="orgs" data-pager="none" aria-label="관련기관 목록" aria-busy="true">
      <div class="swiper"><div class="swiper-wrapper"></div></div>
    </div>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <div class="ft_box">
      <div class="ft_top">
        <div class="ft_call">
          <p class="ft_name">한빛시 청년창업지원센터 창업 상담</p>
          <a class="ft_tel txt_num" href="tel:042-719-3500">042-719-3500</a>
          <p class="ft_hour">평일 09:00–18:00 · 점심 12:00–13:00 · 공간은 평일 21시, 토요일 17시까지</p>
        </div>
        <dl class="ft_addr">
          <div><dt>주소</dt><dd>(34120) 한빛시 중구 창업로 45, 한빛청년창업타운 1–5층</dd></div>
          <div><dt>공간 예약</dt><dd class="txt_num">042-719-3520</dd></div>
          <div><dt>교육 · 행사</dt><dd class="txt_num">042-719-3540</dd></div>
          <div><dt>이메일</dt><dd>startup@hanbit.example</dd></div>
        </dl>
      </div>
      <div class="ft_btm">
        <ul class="ft_links">
          <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
          <li><a href="#" data-soon>이용약관</a></li>
          <li><a href="#" data-soon>이메일무단수집거부</a></li>
          <li><a href="#" data-soon>오시는 길</a></li>
          <li><a href="#" data-soon>사이트맵</a></li>
        </ul>
        <p class="ft_copy">© 2026 Hanbit Youth Startup Center. 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
      </div>
    </div>
  </div>
</footer>

<button class="to_top" type="button">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M9 14.5V3.5M4 8.5l5-5 5 5" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/></svg>
  <span><span class="blind">맨 위로 </span>TOP</span>
</button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>10</b>
</a>
</nav>
