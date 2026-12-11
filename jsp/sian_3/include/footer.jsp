<%-- 시안 3 바닥 : 관련기관 로고 띠(흐름 · 멈춤) · 사이트맵 열 푸터 · 네모 맨 위로 · 시안 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<section class="link_rolling" aria-labelledby="link_tit">
	<div class="inner" id="link_roll">
		<div class="link_head">
			<h2 id="link_tit">관련기관</h2>
			<button type="button" class="roll_stop" id="roll_stop" aria-pressed="false"><i class="icon-pause" aria-hidden="true"></i>흐름 멈춤</button>
		</div>
		<div class="roll_view">
			<div class="roll_track" id="roll_track">
				<ul class="roll_list">
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/daon_city.svg" alt="다온시청" width="176" height="64"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/merchant_union.svg" alt="다온시 상인연합회" width="180" height="96"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/credit_fund.svg" alt="다온시 신용보증재단" width="230" height="64"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/job_center.svg" alt="다온시 일자리센터" width="200" height="56"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/biz_support.svg" alt="도 소상공인지원센터" width="240" height="64"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				<li><a href="#" data-soon><img src="${pageContext.request.contextPath}/img/sian_3/org/market_assoc.svg" alt="다온시 전통시장 상인회" width="210" height="72"><i class="icon-external-link" aria-hidden="true"></i></a></li>
				</ul>
			</div>
		</div>
	</div>
</section>
<footer class="foot_wrap">
	<div class="inner">
		<div class="foot_map">
			<div class="foot_info">
				<a class="logo" href="${pageContext.request.contextPath}/jsp/sian_3/index.jsp"><img src="${pageContext.request.contextPath}/img/sian_3/logo_mark.svg" alt="" width="40" height="40"><span class="logo_txt"><strong>다온시 소상공인 · 상권지원센터</strong></span></a>
				<p>평일 09:00 ~ 18:00 · 점심 12:00 ~ 13:00<br>찾아가는 상담 버스 매주 화 · 목</p>
				<strong>1577-0000</strong>
			</div>
			<nav class="foot_cols" aria-label="사이트맵"><section><h2>센터 소개</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/greeting/greeting.jsp">인사말</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/work/work.jsp">하는 일</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/about/location/location.jsp">오시는 길</a></li></ul></section><section><h2>지원사업</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/biz/bizList.jsp">지원사업 공고</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/fund/fund.jsp">정책자금 안내</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/support/finder/finder.jsp">맞춤 지원 찾기</a></li></ul></section><section><h2>상권 정보</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/map/shopMap.jsp">가게 찾기 지도</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/analysis/analysis.jsp">상권 분석</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/market/alley/alley.jsp">골목상권 소개</a></li></ul></section><section><h2>교육 · 컨설팅</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/edu/eduList.jsp">경영 교육</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/consult/consultForm.jsp">1:1 컨설팅 예약</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/edu/guide/guide.jsp">교육 신청 안내</a></li></ul></section><section><h2>알림 마당</h2><ul><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/notice/noticeList.jsp">공지사항</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/archive/archiveList.jsp">자료실</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/faq/faq.jsp">자주 묻는 질문</a></li><li><a href="${pageContext.request.contextPath}/jsp/sian_3/community/qna/qnaList.jsp">묻고 답하기</a></li></ul></section></nav>
		</div>
		<div class="foot_bottom">
			<div>
				<ul class="foot_links">
					<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/policy/policy.jsp" class="policy_link">개인정보처리방침</a></li>
					<li><a href="${pageContext.request.contextPath}/jsp/sian_3/help/terms/terms.jsp">이용약관</a></li>
					<li><a href="#" data-soon>이메일무단수집거부</a></li>
				</ul>
				<address class="foot_addr">(54321) 다온시 장터로 112 상권지원센터 3층 · help@daon.example</address>
			</div>
			<p>© 2026 다온시 소상공인 · 상권지원센터. 이 화면은 디자인 시안이며 기관 · 가게 · 연락처는 모두 가상입니다.</p>
		</div>
	</div>
	<a href="#top" class="top_btn" aria-label="맨 위로"><i class="icon-arrow-up" aria-hidden="true"></i><span aria-hidden="true">TOP</span></a>
</footer>
<nav aria-label="시안 보기 도구"><a href="${pageContext.request.contextPath}/jsp/index.jsp" class="sian_tool"><i class="icon-layout-grid" aria-hidden="true"></i>시안 목록</a></nav>
