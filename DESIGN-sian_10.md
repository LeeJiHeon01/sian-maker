---
version: 1
name: Teal Startup Steps (청록 창업 계단)
description: 한빛시 청년창업지원센터(가상)용 디자인 언어. "지금 내 단계에서 무엇을 받을 수 있나"를 안내하는 생활형 시안. 따뜻한 흰 바탕 위 짙은 청록 하나로 이끌고, 알약 버튼과 둥근 모서리(8~32px), 계단 모양으로 단계를 보여 준다.

colors:
  primary: "#0c5a52"        # 짙은 청록 — 주요 버튼, 링크, 선택 (흰 글자 7.9:1)
  brand-900: "#062b28"      # 교육 띠 · 푸터 판 · 사진 받침
  accent: "#8fd9c8"         # 짙은 바탕 위 강조 글자 · 선
  hot: "#b5481f"            # 마감 임박 글자 (흰 바탕 5.3:1)
  canvas: "#faf9f6"         # 따뜻한 흰 바탕
  canvas-soft: "#eef3f1"    # 공고 · 소식 바탕
  primary-soft: "#e3f1ee"   # 하위 메뉴 카드 · 교육 추천 배지

typography: Pretendard 하나. 비주얼 58px/800, 섹션 36px/800, 사이트맵 1단계 34px/800, 본문 16px/1.7
radius: 버튼 · 검색 · 배지 알약, 카드 22px, 검색 창 · 푸터 판 32px
motif: 창업 단계 계단 — 단계 탭 높이가 계단처럼 올라감, 로고 계단 선, 섹션 eyebrow 앞 작은 계단, 푸터 오른쪽 아래 계단 선(img/sian_10/steps.svg)
motion: 비주얼 사진이 14초 동안 1.08→1 천천히 당겨짐, 헤더가 내리면 숨고 올리면 나옴(사진 위에서는 투명 → 흰 바탕), 전체 폭 하위 판이 8px 내려오며 나타남, 마감 임박 원에 퍼지는 고리, 공간 칸이 옆으로 펼쳐짐(700ms), 계단 탭 바꾸면 목록이 아래에서 떠오름
---

## 구성 (메인)
1. 비주얼 — 어두운 사진 전체 폭, 투명 헤더가 위에 얹힘. 기관명 · 두 줄 제목 · 분야 나열 · 알약 통합검색 칸. 아래 "지금 접수 중인 공고" 흰 카드 3장(D-day 알약)
2. 창업 단계별 지원 찾기(가운데 정렬) — 계단 탭 3개(예비창업자 · 창업 1년 미만 · 창업 1~3년) → 단계 설명 + 추천 4줄(지원사업 · 교육 · 공간 · 상담 알약)
3. 사업 공고 — 가로선 위 상태 원(접수 중 = 링 · 마감 임박 = 빨간 링 + 퍼지는 고리 · 접수 예정 = 점선) + 아래 카드 4칸. 1024 이하 세로 타임라인
4. 교육과정(짙은 청록) — 왼쪽 머리 · 01 — 05 · 달력 버튼, 오른쪽 사진 카드(개강일 흰 딱지) 슬라이드 + 세로 눈금
5. 회의실 · 스튜디오 예약 — 공간 사진 칸 4개, 누르면 옆으로 펼쳐지며 정원 · 운영 · 오늘 빈 시간 · 예약 버튼. 768 이하 세로로 펼침
6. 센터 소식 — 글자 탭(공지 │ 자료실) + 카드 2×2(첫 카드만 청록), 오른쪽 자주 묻는 질문 아코디언

## 헤더 · 푸터 (CLAUDE.md 6-2)
- 양끝까지 한 줄, 메인에서는 사진 위 투명(스크롤 · 하위 메뉴 열리면 흰 바탕), 내리면 숨음(data-hd="smart")
- 하위 메뉴: 올린 메뉴 하나만 보이는 전체 폭 판 — 왼쪽 큰 메뉴 이름 + 설명, 가운데 큰 링크 2열, 오른쪽 바로 신청 카드
- 전체 메뉴: 전체 화면 흰 판, 왼쪽 큰 1단계 글자, 오른쪽 고른 메뉴의 하위 (휴대폰도 같은 2단)
- 통합검색: 비주얼 안 검색 칸 + 헤더 검색 버튼 → 가운데 뜨는 둥근 창(많이 찾는 말 순위)
- 관련기관: 왼쪽 제목 + 알약 하나에 묶은 ‹ ❚❚ ›, 둥근 흰 칸 3초마다 넘어감
- 푸터: 윗모서리 둥근 짙은 청록 판, 큰 대표 전화 · 주소 상자 · 정책 링크 · 계단 장식
- 맨 위로: 세로로 긴 흰 알약(화살표 + TOP) / 슬라이드 위치: 세로 눈금

## 추가한 클래스 (이 시안)
hd_login · gnb_in · gnb_info · gnb_tit · gnb_desc · gnb_list · gnb_card · logo_stp · logo_dot · srch_rank · dd(_open _hot _soon _end) · tabs · tab · now(_lbl _dot _list _card _top _fld _tit _amt) · tl(_item _st _dot _card _top _fld _tit _dl) · st_open/hot/soon · stg(_tabs _tab _no _pn _info _now _desc _recs) · rec(_type _txt) · t_biz/edu/spc/talk · crs(_img _date _cat _tit _meta _seat) · spc(_item _img _h _btn _no _name _pn _flr _dl) · nws(_list _a _kind _tit _date) · file(_ic _name _size) · faq(_head _tit _list _item _q _btn _mk _txt _ic _a) · org_head · org_ctrl · org_b · org_sl · org_card · ft_box · ft_call · ft_name · ft_tel · ft_hour · ft_addr · hero_srch · hero_q · hero_now · st_li

## 하지 말 것
- 벽돌 주황(hot)을 넓은 면으로 (임박 글자 · 상담 배지만)
- 사진 위 글자를 받침 없이 (photo-shade 그라데이션 유지)
- 실제 부처 · 기관명
