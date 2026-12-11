<%-- 시안 1 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS (페이지 CSS · JS는 각 화면에서 이어서 건다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<%-- 제목 글꼴 Noto Serif KR (SIL OFL) --%>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Serif+KR:wght@600;700&display=swap">
<%-- 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<%-- 슬라이드 Swiper (MIT) : 메인 학습자 이야기 --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@11.1.14/swiper-bundle.min.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/reset.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/layout.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_1/common.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/utilities.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/sian-tools.css">
<script src="${pageContext.request.contextPath}/js/common/boot.js"></script>
<script defer src="https://cdn.jsdelivr.net/npm/swiper@11.1.14/swiper-bundle.min.js"></script>
<script defer src="${pageContext.request.contextPath}/js/sian_1/mock-data.js"></script>
<script defer src="${pageContext.request.contextPath}/js/common/core.js"></script>
<script defer src="${pageContext.request.contextPath}/js/common/kit.js"></script>
<script defer src="${pageContext.request.contextPath}/js/sian_1/ui.js"></script>
