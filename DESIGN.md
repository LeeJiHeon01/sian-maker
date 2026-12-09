---
version: 2
name: Hangyeol Civic
description: 공공기관 대국민 사이트용 디자인 언어. 신뢰감 있는 딥 네이비 띠와 선명한 블루 행동색, 넉넉한 화이트 캔버스 위에 굵은 한글 제목을 올린다. 섹션마다 배경 톤(흰색 · 연한 블루그레이 · 네이비)을 바꿔 리듬을 만들고, 움직임은 부드럽게 감속한다.

colors:
  brand-900: "#0a1a3f"      # 가장 어두운 네이비 — 히어로 오버레이, 강조 띠
  brand-800: "#10265a"      # 네이비 띠 기본
  brand-700: "#1b3a80"      # 네이비 위 카드 테두리·구분선
  primary: "#2251ff"        # 행동색 — 주요 버튼, 링크, 활성 탭, 포커스
  primary-active: "#1638c9"
  primary-soft: "#eaf0ff"   # 활성 배경, 배지 바탕
  accent: "#3fd0ff"         # 네이비 위 하이라이트 전용 (흰 배경에 글자색으로 쓰지 않음)
  on-primary: "#ffffff"
  canvas: "#ffffff"
  canvas-soft: "#f4f7fb"    # 연한 블루그레이 섹션 배경
  surface: "#ffffff"
  ink: "#111827"
  ink-secondary: "#374151"
  ink-muted: "#5b6475"
  ink-faint: "#8a93a3"      # 장식·비활성 전용 (본문 글자로 쓰지 않음)
  hairline: "#e3e7ee"
  footer: "#0d1220"
  footer-ink: "#aab2c2"
  success: "#0f8a45"
  warning: "#d9480f"
  danger: "#d92d20"

typography:
  family: "Pretendard Variable, Pretendard, -apple-system, system-ui, 'Apple SD Gothic Neo', 'Malgun Gothic', sans-serif"
  display: { size: 56px, weight: 800, lineHeight: 1.18, letterSpacing: -1.6px }
  heading-1: { size: 40px, weight: 800, lineHeight: 1.22, letterSpacing: -1.1px }
  heading-2: { size: 30px, weight: 700, lineHeight: 1.28, letterSpacing: -0.7px }
  heading-3: { size: 22px, weight: 700, lineHeight: 1.36, letterSpacing: -0.4px }
  title: { size: 18px, weight: 700, lineHeight: 1.45, letterSpacing: -0.2px }
  body-lg: { size: 18px, weight: 400, lineHeight: 1.65 }
  body-md: { size: 16px, weight: 400, lineHeight: 1.65 }
  body-sm: { size: 15px, weight: 400, lineHeight: 1.55 }
  caption: { size: 13px, weight: 500, lineHeight: 1.5 }
  eyebrow: { size: 13px, weight: 700, lineHeight: 1.4, letterSpacing: 0.6px, transform: uppercase }

rounded: { sm: 6px, md: 10px, lg: 16px, xl: 24px, full: 9999px }

spacing: { 4: 4px, 8: 8px, 12: 12px, 16: 16px, 20: 20px, 24: 24px, 32: 32px, 40: 40px, 48: 48px, 64: 64px, 96: 96px, 120: 120px }

layout:
  container: 1280px
  gutter: 24px (모바일 20px)
  header: 유틸리티 바 36px + 메인 바 80px (모바일 64px)

elevation:
  card: "0 1px 2px rgba(16,38,90,.04), 0 8px 24px rgba(16,38,90,.06)"
  lift: "0 2px 6px rgba(16,38,90,.06), 0 20px 44px rgba(16,38,90,.14)"

motion:
  ease-out: "cubic-bezier(0.22, 1, 0.36, 1)"
  fast: 150ms
  base: 240ms
  slide: 700ms
  reveal: 800ms
---

## 개요

공공기관 사이트에서 사람들이 기대하는 구조(유틸리티 바 · GNB · 큰 비주얼 배너 · 바로가기 아이콘 · 예약/교육 · 공지 · 일정 · 소식 · 관련기관 · 어두운 푸터)를 그대로 따르되, 마감을 세련되게 다듬는다.

- **신뢰감**: 딥 네이비(`brand-800/900`)를 히어로와 예약 띠에 크게 쓴다.
- **행동은 하나의 색**: 버튼·링크·활성 상태는 `primary`(#2251ff)만 쓴다.
- **리듬**: 섹션 배경을 흰색 → 네이비 → 흰색 → 연한 블루그레이 → 어두운 푸터 순으로 바꿔 스크롤에 강약을 준다.
- **굵은 한글 제목**: 800 굵기의 제목 + 영문 eyebrow(대문자, primary 색)로 섹션 시작을 알린다.

## 색

| 역할 | 토큰 | 사용처 |
|---|---|---|
| 행동 | `primary` | 주요 버튼, 링크, 활성 탭 밑줄/배경, 포커스 링, 진행 막대 |
| 신뢰 띠 | `brand-800`, `brand-900` | 히어로 오버레이, 예약 섹션 배경 |
| 하이라이트 | `accent` | 네이비 배경 위 eyebrow·강조 숫자만 |
| 섹션 배경 | `canvas`, `canvas-soft` | 흰 섹션 / 연한 블루그레이 섹션 |
| 상태 | `success` · `warning` · `ink-faint` | 예약 가능 · 마감 임박 · 마감 (반드시 글자와 함께, 색만으로 구분 금지) |

- 텍스트 대비 4.5:1 이상. `ink-faint`, `accent`는 흰 배경 본문 글자에 쓰지 않는다.
- 그라데이션은 히어로 이미지 위 네이비 오버레이에만 쓴다. 보라/핑크 그라데이션 금지.

## 타이포그래피

- 서체 하나: **Pretendard**. 영문 eyebrow도 Pretendard 대문자.
- 제목은 800/700, 본문은 400. 본문 줄간격 1.65, `word-break: keep-all`.
- 숫자(날짜·요금·수량)는 `font-variant-numeric: tabular-nums`.

## 레이아웃

- 컨테이너 1280px, 좌우 여백 24px. **모든 내용은 컨테이너 안**. 배경 띠만 전체 폭.
- 섹션 상하 여백 120px(PC) / 72px(모바일).
- 섹션 머리: eyebrow → 제목 → 설명(선택), 오른쪽에 탭/이전·다음/더보기.
- 브레이크포인트: 1280+ · 1024 · 768 · 600.

## 컴포넌트

- **헤더**: 유틸리티 바(관련 사이트 · 로그인 · 회원가입) + 메인 바(로고 · GNB · 검색 · 전체메뉴). GNB 항목에 올리면 하위 메뉴 패널이 부드럽게 내려온다. 스크롤하면 그림자.
- **히어로 슬라이드**: 전체 폭 이미지 + 네이비 오버레이, 페이드 전환, 자동 넘김 + **정지 버튼 필수**, `01 / 03` 번호와 진행 막대.
- **바로가기**: 히어로 아래쪽에 겹쳐 올라오는 흰 패널, 아이콘 6개. 아이콘은 2톤(primary + primary-soft) 선 아이콘.
- **카드**: 흰 배경, `rounded.lg`, `elevation.card`. 마우스를 올리면 4px 떠오르고 `elevation.lift`, 이미지 1.04배 확대.
- **탭**: 밑줄형(흰 배경) / 알약형(네이비 배경). `role="tablist"` 사용.
- **슬라이드 목록**: Swiper. 이전/다음 + 번호 + 진행 막대. 카드는 잘리지 않고 온전히 보인다.
- **달력**: 월 이동, 오늘 표시, 일정 막대, 아래에 주요 일정 목록.
- **푸터**: `footer` 배경, 기관 정보 · 대표전화 크게 · 정책 링크(개인정보처리방침 강조) · 맨 위로 버튼.

## 움직임

- 전부 `ease-out` 곡선으로 감속. 슬라이드 700ms, 등장 800ms, 호버 240ms.
- 스크롤 등장: 아래에서 24px 떠오르며 페이드인, 형제 요소는 80~120ms 간격.
- `prefers-reduced-motion`이면 모든 움직임과 자동 넘김을 끈다.

## 하지 말 것

- 카드를 화면 오른쪽 끝까지 흘려보내기, 다음 카드 반쯤 걸치기
- 브라우저 기본 가로 스크롤바 노출
- 보라 그라데이션, 글로우, 이모지 아이콘
- 상태를 색으로만 표시
- 자동 넘김을 정지 버튼 없이 쓰기
