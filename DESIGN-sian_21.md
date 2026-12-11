# 시안 21 — 든든세이프 (가상)

다양성 확인용으로 만든 메인 시안 (2026-12-12, SIAN.md "다양성 확인").

## 콘셉트

- 이름: **현장 점검표**
- 유형: 단계 안내형 — 건물 용도 · 면적으로 소화기 수를 세는 계산기가 첫 화면
- 대표색: #B21F2C (355°) · 먹색 #1A1B1E · 밝은 빨강 #FF6B73(어두운 면 위 글자)
- 제목 글꼴: Paperlogy 8 ExtraBold / 6 SemiBold (SIL OFL, CDN @font-face) · 본문 Pretendard
- 모서리: 각짐 2~6
- 모티프: 사선 경고 줄무늬 (`img/sian_21/motif_stripe.svg`, 푸터 윗띠)
- 쓴 레퍼런스 패턴: G-01 핵심 사실 4칸 띠 · C-02 견적 띠 (R1) · X-04 기준 시점 · C-03 면 차이 (R2) · T-05 번호 걸침 (R3)
- 사진: Unsplash 무료 검색 결과, `img/SOURCES.md`. 한 시안 안의 사진은 같은 빛 조건으로 골랐다 (8-2-2)

## 헤더 · 메뉴 · 푸터

- 먹색 한 줄(붙어 따라옴) + 읽은 만큼 차오르는 빨간 선, 하위 메뉴는 설명 붙은 전체 폭 흰 판, 전체 메뉴는 오른쪽 서랍, 맨 위로는 먹색 네모

## 토큰

- 글자 4단계 · 어두운 면 2단계 값은 `css/sian_21/layout.css` `:root`. 대비는 `tools/check_sian.py`가 범위 안인지 확인했다 (8-1-1)

## 추가한 이름

- `calc_*` · `fact_*` · `prod_*` · `cert_*` · `cycle_*` · `case_*` · `service_*` · `file_*` · `quote_btn` · `read_line` · `foot_stripe`

## boxicons로 쓴 아이콘

- 없음 (모두 Lucide)
