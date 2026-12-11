<%-- 시안 4 공통 head : 메타 · 글꼴 · 아이콘 · 공통/시안 CSS · 공통 JS (페이지 CSS · JS는 각 화면에서 이어서 건다) --%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<meta name="view-transition" content="same-origin">
<link rel="preconnect" href="https://cdn.jsdelivr.net" crossorigin>
<%-- 본문 글꼴 Pretendard (SIL OFL) · 제목 글꼴 Wanted Sans (SIL OFL) · 아이콘 Lucide (ISC) --%>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/orioncactus/pretendard@v1.3.9/dist/web/variable/pretendardvariable-dynamic-subset.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/gh/wanteddev/wanted-sans@v1.0.3/packages/wanted-sans/fonts/webfonts/variable/split/WantedSansVariable.min.css">
<link rel="stylesheet" href="https://unpkg.com/lucide-static@1.80.0/font/lucide.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/reset.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_4/layout.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/sian_4/common.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/utilities.css">
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/common/sian-tools.css">
<script src="${pageContext.request.contextPath}/js/common/boot.js"></script>
<script defer src="${pageContext.request.contextPath}/js/sian_4/mock-data.js"></script>
<script defer src="${pageContext.request.contextPath}/js/common/core.js"></script>
<script defer src="${pageContext.request.contextPath}/js/common/kit.js"></script>
<script defer src="${pageContext.request.contextPath}/js/sian_4/ui.js"></script>
