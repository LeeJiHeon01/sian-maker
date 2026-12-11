---
version: 1
name: Navy Notice Board (남색 공고판)
description: 한빛시 청년창업지원센터(가상)용 디자인 언어. "언제까지 무엇을 신청하나"가 먼저 보이는 정보형 시안. 흰 바탕 위 남색 하나로 이끌고, 각진 모서리(4~12px)와 표 · 달력 같은 칸 구조로 공공기관 게시판의 정돈된 느낌을 낸다.

colors:
  primary: "#1f3f8f"        # 남색 — 주요 버튼, 링크, 선택 (흰 글자 9.6:1)
  brand-900: "#0f1d3d"      # 교육 띠 · 예약 날짜 선택 · 맨 위로
  accent: "#ffc56b"         # 남색 위 짧은 강조 글자 · 선 (넓은 면 금지)
  hot: "#b3361d"            # 마감 임박 글자 · 배지 (흰 바탕 6.1:1)
  canvas: "#ffffff"
  canvas-soft: "#f1f4f9"    # 비주얼 · 예약 현황 · 푸터 바탕
  primary-soft: "#e8eefb"   # 달력 일정 칸 · 하위 메뉴 hover

typography: Pretendard 하나. 비주얼 46px/800, 섹션 32px/800, 본문 16px/1.7. 메뉴 이름 위 11px 번호(01–06)
radius: 버튼 · 칩 · 탭 4px, 카드 8px, 달력 · 예약 판 12px, 맨 위로만 알약
motif: 달력 · 공고판 칸 — 비주얼 오른쪽 위 격자 + 점 칸(img/sian_13/grid.svg), 섹션 eyebrow 앞 작은 네모, 로고도 칸 5개 + 강조 칸 1개
motion: 헤더 아래 선이 그림자로, 메뉴 밑줄이 가운데서 펼쳐짐, 하위 판 6px 내려오며 나타남, 사이트맵 창 살짝 커지며 등장, 검색 띠가 위에서 내려옴, 관련기관 두 줄이 반대로 흐름(48초 한 바퀴, 정지 버튼 · 마우스 · 포커스 시 멈춤)
---

## 구성 (메인)
1. 비주얼 — 연한 블루그레이 + 격자 모티프. 왼쪽: 기관명 · 두 줄 제목 · 분야 나열 · 버튼 2개 · "오늘 기준 가장 빠른 마감" 한 줄. 오른쪽: 마감 · 행사 달력(달 이동, 접수 마감 ● · 접수 시작 ■ · 행사 ▬ 모양으로 구분, 날짜 누르면 아래에 일정)
2. 바로가기 6칸 — 비주얼 아래에 걸친 흰 판, 선 아이콘 + 이름 + 지금 상황 한 줄
3. 사업 공고 — 상태 칩 + 표 (상태 배지 · 분야 · 사업명/지원 내용 · 접수 기간 · D-day). 768 이하는 행이 카드(role 유지)
4. 교육과정(남색 띠) — 왼쪽 분야 세로 목록(선택 칸은 노란 세로선), 오른쪽 흰 카드 슬라이드 + 차오르는 막대
5. 공간 예약 현황 — 날짜 탭 + 공간 × 1시간 표 (가능 = 흰 칸 테두리 / 예약됨 = 남색 채움 / 지난 시간 = 빗금)
6. 센터 소식 — 공지 │ 자료실 상자 탭, 자료는 내려받기 아이콘 + 파일명 + 크기 버튼. 오른쪽 12월 행사 일정(날짜 블록)

## 헤더 · 푸터 (CLAUDE.md 6-2)
- 컨테이너 폭 한 줄, 붙어서 따라옴(data-hd="sticky"). 메뉴 이름 위 번호
- 하위 메뉴: 항목 아래 떨어지는 판 — 왼쪽 하위 목록, 오른쪽 "지금 상황" 칸(예: 접수 중 공고 5건)
- 전체 메뉴: 화면 가운데 뜨는 사이트맵 창(3열, 아래 상담 전화 · 로그인), 1280 이하 전체 화면
- 통합검색: 헤더 아래로 펼쳐지는 띠 — 범위 선택 상자 + 입력 + 검색 버튼 + 많이 찾는 말
- 관련기관: 왼쪽 제목 + 두 줄 로고 띠(반대 방향) + 둥근 네모 정지 하나
- 푸터: 밝은 블루그레이, 사이트맵 6열 + 상담 창구(창업 · 공간 · 교육 전화) 줄 + 정책 링크 · 주소
- 맨 위로: "위로" 글자 붙은 남색 알약 / 슬라이드 위치: 차오르는 막대

## 추가한 클래스 (이 시안)
gnb_no · gnb_list · gnb_pick · hd_acnt · hd_bars · hd_mtxt · sel · sel_in · srch_tags · badge · bd_open/hot/soon/end · chips · chip · chip_n · qk_item · qk_ic · qk_txt · biz_wrap · biz_tbl · biz_row · biz_st · biz_fld · biz_name · biz_prd · biz_lbl · biz_dd · crs(_img _cat _body _tit _dl _seat) · edu_cats · edu_cat · cal(_head _lbl _tit _nav _btn _tbl _num _day _n _mks _mk _lgd _pick _ptit _plist _tag _none) · tg_end/open/evt · mk_end/open/evt · rsv(_days _day _scrl _tbl _name _c _act _end _lgd _mk _rule) · st_ok/full/past · tabs · tab · ntc(_list _item _pin _txt _date) · file(_ic _name _size) · evt(_item _date _body _name _meta) · org_vp · org_row · org_track · org_list · org_item · org_btn · ft_brand · ft_desc · ft_map · ft_col · ft_mtit · ft_desk · ft_hour · ft_addr

## 하지 말 것
- 벽돌 빨강(hot) · 노랑(accent)을 넓은 면으로 (임박 글자 · 배지 · 짧은 선만)
- 상태를 색만으로 (배지 글자 + 점 모양, 달력은 ● ■ ▬, 예약 표는 채움 · 테두리 · 빗금)
- 실제 부처 · 기관명
