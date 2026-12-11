---
version: 1
name: Violet Neighborhood Map (보라 동네 문화지도)
description: 한빛시 생활문화재단(가상)용 디자인 언어. "우리 동네 센터에서 지금 무엇을 할 수 있나"를 지도와 층 도면으로 보여 주는 공간형 시안. 연한 라일락 회색 바탕 위 짙은 보라 하나로 이끌고, 넓은 고딕 제목, 둥근 판(16–32px)과 알약 고르기, 동네 길 선을 장식으로 쓴다. 사진은 작게, 도식이 주인공.

colors:
  primary: "#6d288f"        # 짙은 보라 280° — 주요 버튼, 링크, 선택 (흰 글자 8.9:1)
  brand-900: "#241035"      # 센터 고르기 줄 · 공연 현황 띠 · 푸터
  accent: "#d9c2f0"         # 짙은 보라 위 강조 글자 · 선
  hot: "#b3401a"            # 마감 임박 · 강좌 (흰 바탕 5.7:1)
  canvas: "#f4f1f8"         # 라일락 회색 바탕
  canvas-soft: "#e9e3f2"    # 지도 비주얼 · 소식 띠
  map: land #e4dcef · water #cfe0ef (장식)

typography: 제목 G마켓 산스 Bold/Medium (비주얼 46px, 섹션 34px), 본문 Pretendard 16px/1.7
radius: 버튼 16px, 카드 24px, 큰 판 · 시트 32px, 고르기 · 배지 알약
motif: 동네 길 선 — 지도 약도의 흰 길, 둥근 핀, 푸터 오른쪽 아래 점선 길(img/sian_16/route.svg), 섹션 머리 앞 고리 표시
motion: 헤더가 스크롤하면 위 줄이 접히고 바가 낮아짐(360ms), 고른 핀에 퍼지는 고리, 가로 띠 하위 메뉴가 6px 내려옴, 시트가 위에서 48px 내려옴, 도면 방 고르면 2px 떠오름, 후기 띠가 60초에 한 바퀴(올리거나 포커스하면 멈춤)
---

## 구성 (메인)
1. 지도 비주얼 — 왼쪽 제목 + 센터 카드, 오른쪽 동네 약도 위 센터 핀 3개 (지도 · 도면)
2. 바로가기 — 흰 둥근 판 6칸, 첫 칸만 보라, 지도 아래로 걸침 (겹치기)
3. 주간 행사 일정 — 주 고르기 + 요일 7칸이 선으로 이어진 타임라인 (타임라인)
4. 공연 예매 현황 (짙은 보라) — 흰 판 위 표, 남은 좌석 막대 (표 · 현황판)
5. 층 도면에서 공간 고르기 — 도면 1.9 : 정보 1, 방 버튼 (지도 · 도면, 비대칭 나눔)
6. 문화강좌 — 가운데 분야 탭 + 사진 · 목록 넓은 판 (탭 + 넓은 판)
7. 소식 — 공지 목록 1 : 매거진 카드 슬라이드 1.5 (카드 슬라이드는 여기 하나)
8. 시민 후기 — 가로로 흐르는 글 띠 (가로로 흐르는 띠)

## 헤더 · 푸터 (CLAUDE.md 6-2)
- 2단: 짙은 보라 "센터 고르기" 줄(전체 · 한빛 · 은하강 · 솔뫼 = 사이트 전체 거르기, App.store) + 흰 메인 바(로고 · 메뉴 · 검색 · 메뉴 버튼)
- 줄어듦 (data-hd="shrink"): 위 줄 접힘, 바 80 → 68px
- 하위 메뉴: 헤더 아래 전체 폭 연보라 가로 띠 (메뉴 이름 · 설명 + 알약 링크)
- 전체 메뉴: 위에서 내려오는 둥근 시트 — 맨 위 검색 칸 + 많이 찾는 말 + 6열 사이트맵 (검색 버튼도 같은 시트를 열고 검색 칸에 포커스)
- 관련기관: 왼쪽 제목 + 알약 이름 롤링 + 오른쪽 끝 한 알약에 묶은 ‹ ❚❚ ›
- 푸터: 위 연보라 센터 3곳 카드 띠 + 아래 짙은 보라 판(재단 정보 · 정책 링크 · 길 선 장식)
- 맨 위로: 둥근 네모 보라(화살표 + TOP) / 슬라이드 위치: 테두리 고리(지금 칸 채움)

## 추가한 클래스 (이 시안)
hd_top · hd_ti · ctr_pick · ctr_lbl · hd_open · hd_acct · hd_bar · hd_bi · logo_mk · logo_bg · logo_rd · logo_pt · logo_txt · gnb_in · gnb_tit · srch · srch_q · srch_hot · nav_x · pill · sl_btn · bdg(_ok _few _end) · ctr_card · ctr(_kick _on _off _name _addr _dl _act _sum _row) · map(_svg _land _park _water _road _txt _note) · pin(_eh _hb _sm _dot _lbl) · qk(_list _a) · wk(_sec _pick _day _date _dow _dot _list _ev _type _tit _meta _none) · t_show/exhi/class/event · tbl_box · tbl_scr · shw(_sec _tbl _gen _tit) · seat(_bar _fill _txt) · flr(_bar _ctr _tabs _tab _body) · plan(_box _lgd) · rm · lg_ok/full/none · room(_img _loc _name _dl _sub _time _full _hint) · crs(_sec _tabs _tab _pn _img _cap _side _note _cnt _list _row _a _day _txt _tit _meta _seat) · nws · ntc(_head _list _row _a _pin _cat _txt _date) · mgz(_head _tit) · mag(_a _img _ph _kind _tit _sub _date) · rvw(_sec _head _tit _stop) · flow(_trk _list _item _q _by) · org_vp · org_track · org_chip · org_ctrl · ft_band · ft_ctrs · ft_ctr · ft_main · ft_in · ft_deco
