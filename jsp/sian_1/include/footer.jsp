<%-- 시안 1 바닥 : 관련기관(움직이지 않는 칸) · 푸터(링크 줄 · 주소 · 연락처 표) · 맨 위로 · 시안 목록 바로가기 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner">
		<h2 id="link_tit">관련기관</h2>
		<ul>
			<li><a href="#" data-soon>가람시청<i class="icon-external-link" aria-hidden="true"></i></a></li>
			<li><a href="#" data-soon>가람시 교육지원청<i class="icon-external-link" aria-hidden="true"></i></a></li>
			<li><a href="#" data-soon>가람시 도서관<i class="icon-external-link" aria-hidden="true"></i></a></li>
			<li><a href="#" data-soon>가람시 청년센터<i class="icon-external-link" aria-hidden="true"></i></a></li>
			<li><a href="#" data-soon>도 평생교육진흥원<i class="icon-external-link" aria-hidden="true"></i></a></li>
			<li><a href="#" data-soon>가람시 자원봉사센터<i class="icon-external-link" aria-hidden="true"></i></a></li>
		</ul>
	</div>
</section>
<footer class="foot_wrap">
	<div class="inner">
		<ul class="foot_links">
			<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/policy/policy.jsp" class="policy_link">개인정보처리방침</a></li>
			<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/terms/terms.jsp">이용약관</a></li>
			<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/terms/terms.jsp#art_5">이메일무단수집거부</a></li>
			<li><a href="${pageContext.request.contextPath}/jsp/sian_1/about/location/location.jsp">오시는 길</a></li>
			<li><a href="${pageContext.request.contextPath}/jsp/sian_1/help/sitemap/sitemap.jsp">사이트맵</a></li>
		</ul>
		<div class="foot_body">
			<div class="foot_left">
				<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_1/index.jsp">
					<img src="${pageContext.request.contextPath}/img/sian_1/logo_mark.svg" alt="" width="36" height="36">
					<span class="logo_txt"><strong>가람시 평생학습관</strong></span>
				</a>
				<address class="foot_addr">(12345) 가람시 배움로 48 가람시 평생학습관 · 운영 가람시 평생교육과<br>사업자등록번호 000-00-00000 · 대표 이메일 learn@garam.example</address>
				<p class="foot_copy">© 2026 가람시 평생학습관. 이 화면은 디자인 시안이며 기관 · 연락처는 모두 가상입니다.</p>
			</div>
			<div class="foot_right">
				<dl class="foot_contact">
					<div><dt>대표 전화</dt><dd>031-555-2740</dd></div>
					<div><dt>수강 문의</dt><dd>031-555-2744</dd></div>
					<div><dt>대관 문의</dt><dd>031-555-2751</dd></div>
					<div><dt>운영 시간</dt><dd>평일 09:00 ~ 22:00<small>토 09:00 ~ 18:00 · 일 · 공휴일 휴관</small></dd></div>
				</dl>
			</div>
		</div>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><i class="icon-arrow-up" aria-hidden="true"></i><span>맨 위로</span></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="${pageContext.request.contextPath}/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
