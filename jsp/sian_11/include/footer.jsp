<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- 시안 11 푸터 — 관련기관: 움직이지 않는 칸 표 (신문 광고란처럼 먹선으로 나눈 이름 칸, data-org-static).
     푸터: 짙은 와인 바탕, 위 정책 링크 줄, 가운데 센터 3곳 연락처 표(<table>), 아래 재단 정보.
     맨 위로 = 먹선 테두리 원. 기관 · 연락처는 모두 가상. --%>
<section class="org" data-org-static aria-labelledby="org-tit">
  <div class="inner org_in">
    <h2 class="org_tit" id="org-tit">관련기관</h2>
    <ul class="org_list">
      <li><a class="org_cell" href="#" data-soon>한빛시 문화예술과</a></li>
      <li><a class="org_cell" href="#" data-soon>한빛문화예술회관</a></li>
      <li><a class="org_cell" href="#" data-soon>한빛시립미술관</a></li>
      <li><a class="org_cell" href="#" data-soon>한빛시 평생학습관</a></li>
      <li><a class="org_cell" href="#" data-soon>한빛 지역문화네트워크</a></li>
      <li><a class="org_cell" href="#" data-soon>한빛시 자원봉사센터</a></li>
    </ul>
  </div>
</section>

<footer class="ft">
  <div class="inner">
    <ul class="ft_links">
      <li><a class="is_key" href="#" data-soon>개인정보처리방침</a></li>
      <li><a href="#" data-soon>이용약관</a></li>
      <li><a href="#" data-soon>이메일무단수집거부</a></li>
      <li><a href="#" data-soon>오시는 길</a></li>
      <li><a href="#" data-soon>사이트맵</a></li>
    </ul>
    <div class="ft_body">
      <div class="ft_info">
        <p class="ft_logo">한빛시 생활문화재단</p>
        <p class="ft_addr">(34920) 한빛시 중구 문화로 12, 한빛 생활문화센터 4층 재단 사무국<br>대표 042-610-7000 · 팩스 042-610-7009 · 고유번호 000-82-00000</p>
      </div>
      <div class="ft_tbl_w" tabindex="0" role="region" aria-label="센터별 연락처 표">
        <table class="ft_tbl">
          <caption class="blind">생활문화센터 3곳 연락처와 운영 시간</caption>
          <colgroup><col class="w_25"><col><col class="w_20"></colgroup>
          <thead>
            <tr><th scope="col">센터</th><th scope="col">운영 시간</th><th scope="col">전화</th></tr>
          </thead>
          <tbody>
            <tr><th scope="row">한빛 생활문화센터</th><td>화–일 09:00–22:00 · 월 휴관</td><td class="txt_num">042-610-7100</td></tr>
            <tr><th scope="row">은하강 생활문화센터</th><td>화–일 10:00–22:00 · 월 휴관</td><td class="txt_num">042-610-7200</td></tr>
            <tr><th scope="row">솔뫼 생활문화센터</th><td>화–토 09:00–21:00 · 일 · 월 휴관</td><td class="txt_num">042-610-7300</td></tr>
          </tbody>
        </table>
      </div>
    </div>
    <p class="ft_copy">© 2026 Hanbit Life &amp; Culture Foundation. 화면 시안이며 기관명과 정보는 모두 가상입니다.</p>
  </div>
</footer>

<button class="to_top" type="button"><i class="bx bx-up-arrow-alt" aria-hidden="true"></i><span class="blind">맨 위로</span></button>

<%-- 시안 목록으로 돌아가기 (테스트용, 실제 사이트에는 넣지 않음 · 스타일 css/common/sian-tools.css) --%>
<nav class="sian_tool" aria-label="시안 확인 도구">
<a class="sian_back" href="${pageContext.request.contextPath}/jsp/index.jsp">
  <svg viewBox="0 0 18 18" aria-hidden="true"><path d="M11 4L6 9l5 5" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/></svg>
  시안 목록 <b>11</b>
</a>
</nav>
