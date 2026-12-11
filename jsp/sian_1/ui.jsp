<%-- 시안 1 컴포넌트 모음 : main.css 없이 공통 부품(버튼 · 배지 · 상태 · 더보기 · 섹션 머리 · 빈 상태 · 불러오는 중 · 토스트)을 확인한다 --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ko">
<head>
<%@ include file="/jsp/sian_1/include/head.jsp" %>
<title>컴포넌트 모음 | 가람시 평생학습관</title>
</head>
<body data-page="ui" data-ctx="${pageContext.request.contextPath}">
<%@ include file="/jsp/sian_1/include/header.jsp" %>
<main id="main_con" class="ui_page">
	<div class="inner">
		<h1 class="main_tit">컴포넌트 모음</h1>
		<p class="main_exp">시안 1에서 여러 화면이 같이 쓰는 부품입니다.</p>

		<section class="ui_sec" aria-labelledby="ui_btn">
			<h2 id="ui_btn">버튼</h2>
			<div class="ui_row">
				<button type="button" class="btn btn-primary">수강 신청</button>
				<button type="button" class="btn btn-dark">대관 신청<i class="icon-arrow-right" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-line-dark">강좌 안내 보기</button>
				<button type="button" class="btn btn-line-primary">관심 강좌 담기</button>
				<button type="button" class="btn btn-danger">수강 취소</button>
				<button type="button" class="btn btn-line-danger">삭제</button>
			</div>
			<div class="ui_row">
				<button type="button" class="btn btn-primary sm">작은 버튼</button>
				<button type="button" class="btn btn-primary lg">큰 버튼</button>
				<button type="button" class="btn btn-icon" aria-label="이전"><i class="icon-chevron-left" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" aria-label="다음"><i class="icon-chevron-right" aria-hidden="true"></i></button>
				<button type="button" class="btn btn-icon" aria-label="다음" disabled><i class="icon-chevron-right" aria-hidden="true"></i></button>
			</div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_badge">
			<h2 id="ui_badge">배지 · 상태 · 분류</h2>
			<div class="ui_row">
				<span class="badge state ing">접수 중</span>
				<span class="badge state soon">마감 임박</span>
				<span class="badge state wait">대기 접수</span>
				<span class="badge state end">마감</span>
				<span class="badge">고정</span>
				<span class="badge md state ing">접수 중</span>
				<span class="cate">생활 기술</span>
			</div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_link">
			<h2 id="ui_link">더보기 · 알림</h2>
			<div class="ui_row">
				<a href="#" class="link_more" data-soon>전체 강좌<i class="icon-arrow-right" aria-hidden="true"></i></a>
				<button type="button" class="btn btn-line-dark sm" data-soon>토스트 띄우기</button>
			</div>
		</section>

		<section class="ui_sec" aria-labelledby="ui_state">
			<h2 id="ui_state">빈 상태 · 불러오는 중</h2>
			<div class="ui_row">
				<div class="ui_box">
					<div class="no_list" role="status"><i class="icon-inbox" aria-hidden="true"></i><p>조건에 맞는 강좌가 없습니다.</p></div>
				</div>
				<div class="ui_box">
					<div class="no_list" role="status"><i class="icon-circle-alert" aria-hidden="true"></i><p>목록을 불러오지 못했습니다.</p><button type="button" class="btn btn-line-dark sm"><i class="icon-refresh-cw" aria-hidden="true"></i>다시 시도</button></div>
				</div>
				<div class="ui_box p15">
					<div class="skel_box" aria-hidden="true"><span class="skel_line"></span><span class="skel_line"></span><span class="skel_line"></span></div>
				</div>
			</div>
		</section>
	</div>
</main>
<%@ include file="/jsp/sian_1/include/footer.jsp" %>
</body>
</html>
