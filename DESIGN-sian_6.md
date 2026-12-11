---
version: 2
name: Hangyeol Sprout
description: 시민 대상 AI·코딩 교육센터용 디자인 언어. 연한 민트 바탕과 맑은 그린 행동색으로 "처음이어도 괜찮다"는 인상을 주고, 수강 신청 띠만 깊은 숲색으로 무게를 싣는다. 둥근 모서리와 노란 햇살색 강조로 친근하게, 정보(일정·정원·마감)는 숫자로 분명하게.

colors:
  brand-900: "#0b3b2a"      # 가장 어두운 숲색 — 토스트, 버튼 hover 반전
  brand-800: "#0f4a35"      # 수강 신청 띠 배경
  brand-700: "#1c6448"      # 숲색 위 구분선·입력 테두리
  primary: "#12805c"        # 행동색 — 주요 버튼, 링크, 활성 상태, 포커스 (흰 배경 대비 4.9:1)
  primary-active: "#0b6447"
  primary-soft: "#e2f4ea"   # 활성 배경, 태그 바탕
  mint: "#eef8f1"           # 히어로 바탕
  accent: "#a7e3c4"         # 연한 민트 — 숲색 위 강조 글자 · 작은 번호 원만. 넓은 면 채우기 금지 (공공기관 사이트에 형광 라임 X)
  sun: "#ffd65c"            # 노란 강조 — 마감 D-day 스티커, 히어로 정보 칩 (글자는 ink)
  sun-soft: "#fff5d1"
  sun-ink: "#7a5300"
  info: "#2f5bd3"           # 달력 '접수 · 안내' 구분
  info-soft: "#e9efff"
  on-primary: "#ffffff"
  canvas: "#ffffff"
  canvas-soft: "#f4f8f5"    # 연한 그린그레이 섹션 배경
  surface: "#ffffff"
  ink: "#15211b"
  ink-secondary: "#34433b"
  ink-muted: "#586860"
  ink-faint: "#8d9b93"      # 장식·비활성 전용
  hairline: "#e0e9e3"
  input-border: "#c7d4cc"
  footer: "#101a15"
  footer-ink: "#a8b7ae"
  success: "#0f7a3f"
  warning: "#c2410c"
  danger: "#d92d20"

typography:
  family: "Pretendard Variable, Pretendard, -apple-system, system-ui, 'Apple SD Gothic Neo', 'Malgun Gothic', sans-serif"
  display: { size: 58px, weight: 800, lineHeight: 1.16, letterSpacing: -1.8px }
  heading-1: { size: 40px, weight: 800, lineHeight: 1.22, letterSpacing: -1.1px }
  heading-2: { size: 30px, weight: 700, lineHeight: 1.28, letterSpacing: -0.7px }
  heading-3: { size: 22px, weight: 700, lineHeight: 1.36, letterSpacing: -0.4px }
  title: { size: 18px, weight: 700, lineHeight: 1.45, letterSpacing: -0.2px }
  quote: { size: 20px, weight: 500, lineHeight: 1.65, letterSpacing: -0.3px }
  body-lg: { size: 18px, weight: 400, lineHeight: 1.65 }
  body-md: { size: 16px, weight: 400, lineHeight: 1.65 }
  body-sm: { size: 15px, weight: 400, lineHeight: 1.6 }
  caption: { size: 13px, weight: 500, lineHeight: 1.5 }

rounded: { sm: 8px, md: 12px, lg: 18px, xl: 28px, full: 9999px }

spacing: { 4: 4px, 8: 8px, 12: 12px, 16: 16px, 20: 20px, 24: 24px, 32: 32px, 40: 40px, 48: 48px, 64: 64px, 96: 96px, 120: 120px }

layout:
  container: 1280px
  gutter: 24px (모바일 20px)
  header: 유틸리티 바 36px + 메인 바 80px (모바일 64px)

elevation:
  card: "0 1px 2px rgba(15,74,53,.05), 0 8px 24px rgba(15,74,53,.07)"
  lift: "0 2px 6px rgba(15,74,53,.07), 0 20px 44px rgba(15,74,53,.14)"

motion:
  ease-out: "cubic-bezier(0.22, 1, 0.36, 1)"
  fast: 150ms
  base: 240ms
  slide: 700ms
  reveal: 800ms
---

## 개요

공공 교육기관 사이트 골격(유틸리티 바 · GNB · 메인 비주얼 · 바로가기 · 과정 · 신청 · 일정/공지 · 후기 · 관련기관 · 어두운 푸터)은 시안 5과 같고, 인상은 정반대로 밝다.

- **사용 장면**: 50~60대 시민, 퇴근한 직장인, 자녀 캠프를 알아보는 보호자가 낮이나 저녁에 집에서 휴대폰·노트북으로 과정을 고른다. 그래서 밝은 바탕, 큰 글자, 숫자로 된 일정·정원.
- **바탕은 민트, 행동은 그린 하나**: 히어로는 `mint` 바탕에 사진을 둥근 카드로 올린다(어두운 오버레이 없음). 버튼·링크·활성 상태는 `primary`만.
- **무게는 한 곳에**: 수강 신청 띠만 `brand-800` 숲색. 사이트에서 가장 중요한 행동이 가장 무겁게 보인다.
- **햇살색은 스티커처럼 작게**: `sun`은 마감 D-day, 히어로 정보 칩에만. 넓은 면적에 쓰지 않는다.

## 색

| 역할 | 토큰 | 사용처 |
|---|---|---|
| 행동 | `primary` | 주요 버튼, 링크, 활성 필터·탭, 포커스 링, 진행 막대 |
| 무게 띠 | `brand-800` | 수강 신청 섹션 |
| 바탕 | `mint` · `canvas` · `canvas-soft` | 히어로 / 흰 섹션 / 일정·공지 섹션 |
| 하이라이트 | `accent` | 숲색 띠 위 강조 단어·단계 번호만 |
| 스티커 | `sun` | 마감 D-day, 히어로 정보 칩 |
| 상태 | `success` · `warning` · `ink-muted` | 모집 중 · 마감 임박 · 대기 접수 (반드시 글자와 함께) |

- 텍스트 대비 4.5:1 이상. `ink-faint`, `accent`, `sun`은 흰 배경 글자색으로 쓰지 않는다.
- 그라데이션 금지(스켈레톤 반짝임 제외).

## 타이포그래피

- 서체 하나: **Pretendard**. 영문 eyebrow는 쓰지 않는다 — 제목이 스스로 시작을 알린다.
- 제목 800/700, 본문 400, 후기 인용 500. 본문 줄간격 1.6 이상, `word-break: keep-all`.
- 날짜·시간·정원은 `tabular-nums`.

## 레이아웃

- 컨테이너 1280px, 좌우 여백 24px. 모든 내용은 컨테이너 안, 배경 띠만 전체 폭.
- 섹션 상하 여백 120px(PC) / 72px(모바일).
- 섹션마다 구조가 다르다: 히어로 2단 → 바로가기 패널 → 과정 슬라이드 → 신청 2단(절차 + 폼) → 달력 + 공지/FAQ → 후기(왼쪽 제목, 오른쪽 슬라이드).
- 브레이크포인트: 1280+ · 1024 · 768 · 600.

## 컴포넌트

- **히어로**: 왼쪽 문구·버튼, 오른쪽 `rounded.xl` 사진 + 노란 정보 칩. 페이드 슬라이드, 자동 넘김 + 정지 버튼, `01 / 03`.
- **과정 카드**: 흰 바탕, `rounded.lg`, 테두리 없이 `elevation.card`. 사진 위 레벨 태그 + D-day 스티커, 일정 표, 정원 막대(숫자 병기), 찜 버튼. hover 시 4px 떠오르고 사진 1.05배.
- **필터 칩**: 알약형, 선택 시 `primary` 채움. `aria-pressed`.
- **신청 폼**: 숲색 띠 위 흰 카드. 오류는 입력 아래 빨간 글자 + 테두리, 성공하면 카드가 접수 완료 상태로 바뀐다.
- **공지 목록**: 카드가 아니라 줄 목록(태그 · 제목 · 날짜). FAQ는 아코디언.
- **후기 카드**: `canvas-soft` 바탕, 그림자 없음. 큰 따옴표 대신 인용 글자 크기로 위계.
- **푸터**: `footer` 바탕, 대표전화 크게, 개인정보처리방침 강조.

## 움직임

- 전부 `ease-out`. 슬라이드 700ms, 등장 800ms, hover 240ms.
- 대표 순간 하나: 히어로 사진이 슬라이드마다 살짝 확대되며 바뀌고, 정보 칩이 늦게 떠오른다.
- `prefers-reduced-motion`이면 움직임과 자동 넘김을 끈다.

## 하지 말 것

- 영문 eyebrow, 그라데이션 글자, 이모지 아이콘
- 히어로에 어두운 오버레이
- 카드를 화면 끝까지 흘리기, 다음 카드 반쯤 걸치기, 가로 스크롤바
- 상태를 색으로만 표시
- 자동 넘김을 정지 버튼 없이 쓰기
