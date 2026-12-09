<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 12 푸터 — 관련기관: 연보라 알약 이름이 흐르는 띠 + 오른쪽 끝 한 알약에 묶은 ‹ ❚❚ › (core.js 롤링).
     푸터: 위 연보라 "센터 바로가기 띠"(센터 3곳 카드) + 아래 짙은 보라 판(정책 링크 · 재단 정보 · 동네 길 선 장식).
     맨 위로 = 둥근 네모 보라 버튼(화살표 + TOP). 기관 · 연락처는 모두 가상. --%>
<section class="org" aria-labelledby="org-tit">
  <div class="inner org_in">
    <h2 class="org_tit" id="org-tit">관련기관</h2>
    <div class="org_vp">
      <ul class="org_track">
        <li><a class="org_chip" href="#" data-soon>한빛시 문화예술과</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛문화예술회관</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛시립미술관</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛시 평생학습관</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛 지역문화네트워크</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛시 자원봉사센터</a></li>
        <li><a class="org_chip" href="#" data-soon>한빛시 마을공동체지원센터</a></li>
      </ul>
    </div>
    <div class="org_ctrl">
      <button type="button" data-org="prev" aria-label="이전 기관"><i class="bx bx-chevron-left" aria-hidden="true"></i></button>
      <button type="button" data-org="toggle" aria-label="자동 넘김 정지"><i class="bx bx-pause ic_pause" aria-hidden="true"></i><i class="bx bx-play ic_play" aria-hidden="true"></i></button>
      <button type="button" data-org="next" aria-label="다음 기관"><i class="bx bx-chevron-right" aria-hidden="true"></i></button>
    </div>
  </div>
</section>

<footer class="ft">
  <div class="ft_band">
    <div class="inner">
      <ul class="ft_ctrs">
        <li class="ft_ctr"><b>한빛 생활문화센터</b><span>중구 문화로 12</span><span class="txt_num">042-610-7100 · 화–일 09:00–22:00</span></li>
        <li class="ft_ctr"><b>은하강 생활문화센터</b><span>서구 강변북로 208</span><span class="txt_num">042-610-7200 · 화–일 10:00–22:00</span></li>
        <li class="ft_ctr"><b>솔뫼 생활문화센터</b><span>북구 솔뫼길 31</span><span class="txt_num">042-610-7300 · 화–토 09:00–21:00</span></li>
      </ul>
    </div>
  </div>
  <div class="ft_main">
    <div class="inner ft_in">
      <div class="ft_info">
        <p class="ft_logo">한빛시 생활문화재단</p>
        <p class="ft_addr">(34920) 한빛시 중구 문화로 12, 한빛 생활문화센터 4층 · 대표 042-610-7000 · 팩스 042-610-7009</p>
        <p class="ft_copy">© 2026 Hanbit Life &amp; Culture Foundation. 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
      </div>
      <ul class="ft_links">
        <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
        <li><a href="#" data-soon>이용약관</a></li>
        <li><a href="#" data-soon>이메일무단수집거부</a></li>
        <li><a href="#" data-soon>오시는 길</a></li>
        <li><a href="#" data-soon>사이트맵</a></li>
      </ul>
    </div>
    <img class="ft_deco" src="${pageContext.request.contextPath}/img/sian_12/route.svg" alt="" width="640" height="200">
  </div>
</footer>

<button class="to_top" type="button"><i class="bx bx-up-arrow-alt" aria-hidden="true"></i><span><span class="blind">맨 위로 </span>TOP</span></button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>12</b>
</a>
</nav>
