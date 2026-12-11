<%-- 시안 2 바닥 : 흐르는 관련기관 띠(정지 버튼) · 어두운 푸터(대표 전화 · 연락처 · 링크 · 주소) · 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner" id="link_roll">
		<div class="link_head"><h2 id="link_tit">관련기관</h2><button type="button" class="roll_stop" id="roll_stop" aria-pressed="false" aria-label="관련기관 띠 멈추기"><i class="icon-pause" aria-hidden="true"></i><i class="icon-play" aria-hidden="true"></i></button></div>
		<div class="roll_view"><div class="roll_track"><span><a href="#" data-soon>가람시청<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람시 교육지원청<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람시 도서관<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람시 청년센터<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>도 평생교육진흥원<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람시 자원봉사센터<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람문화재단<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon>가람시 일자리센터<i class="icon-external-link" aria-hidden="true"></i></a></span><span aria-hidden="true"><a href="#" data-soon tabindex="-1">가람시청<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람시 교육지원청<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람시 도서관<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람시 청년센터<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">도 평생교육진흥원<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람시 자원봉사센터<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람문화재단<i class="icon-external-link" aria-hidden="true"></i></a><a href="#" data-soon tabindex="-1">가람시 일자리센터<i class="icon-external-link" aria-hidden="true"></i></a></span></div></div>
	</div>
</section>
<footer class="foot_wrap">
	<div class="inner">
		<div class="foot_top">
			<div class="foot_call"><span>가람시 평생학습관 대표 전화</span><strong>031-555-2740</strong><p>평일 09:00 ~ 22:00 · 토 09:00 ~ 18:00 · 일 · 공휴일 휴관</p></div>
			<dl class="foot_contact">
				<div><dt>수강 문의</dt><dd>031-555-2744</dd></div>
				<div><dt>대관 문의</dt><dd>031-555-2751</dd></div>
				<div><dt>동아리 문의</dt><dd>031-555-2763</dd></div>
			</dl>
		</div>
		<div class="foot_body">
			<div>
				<ul class="foot_links">
					<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/policy/policy.jsp" class="policy_link">개인정보처리방침</a></li>
					<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp">이용약관</a></li>
					<li><a href="${pageContext.request.contextPath}/jsp/sian_2/help/terms/terms.jsp#art_5">이메일무단수집거부</a></li>
					<li><a href="${pageContext.request.contextPath}/jsp/sian_2/about/location/location.jsp">오시는 길</a></li>
				</ul>
				<address class="foot_addr">(12345) 가람시 배움로 48 가람시 평생학습관 · 운영 가람시 평생교육과 · 대표 이메일 learn@garam.example</address>
			</div>
			<p class="foot_copy">© 2026 가람시 평생학습관.<br>이 화면은 디자인 시안이며 기관 · 연락처는 모두 가상입니다.</p>
		</div>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><i class="icon-arrow-up" aria-hidden="true"></i></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="${pageContext.request.contextPath}/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
