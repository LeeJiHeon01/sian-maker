/* js/sian_12/mock-data.js — 시안 12(온누리청년정책센터 · 초록 청년살이) 가상 데이터 (window.MOCK). 기관 · 사람 · 연락처는 모두 가상 */
window.MOCK = {
  today: '2026-11-23',   // D-day · 요일 계산 기준일 (고정)

  /* 메인 사진 슬라이드 */
  slides: [
    { img: 'main/hero-lounge.jpg', eye: '청년공간 예약', title: '온누리청년허브 3–5층,\n스터디룸 · 촬영실을 무료로 씁니다', desc: '만 19–39세 회원이면 하루 2타임까지. 이번 주 빈 시간 41타임.', link: '#spaces', btn: '빈 시간 보기' },
    { img: 'facility/coworking.jpg', eye: '지원사업 · 11월 26일 마감', title: '청년 월세 한시 지원,\n월 20만 원씩 12개월', desc: '무주택 · 중위소득 60% 이하 만 19–34세. 서류 3종, 온라인 신청 10분.', link: '#programs', btn: '신청 조건 보기' },
    { img: 'news/workshop.jpg', eye: '프로그램 · 12월 19일', title: '연말 청년 네트워킹 파티,\n선착순 60명 신청 중', desc: '창업 · 취업 · 동네 모임을 하는 청년들이 한자리에. 1층 라운지, 저녁 7시.', link: '#week', btn: '이번 주 프로그램' }
  ],

  /* 자주 찾는 서비스 (글자 + 지금 상황 한 줄) */
  quick: [
    { label: '맞춤 정책 찾기', sub: '조건 3개 · 1분', href: '#' },
    { label: '월세 지원 신청', sub: '11.26 마감 · D-3', href: '#programs' },
    { label: '청년공간 예약', sub: '오늘 빈 시간 9타임', href: '#spaces' },
    { label: '신청 내역 조회', sub: '로그인 후 확인', href: '#' },
    { label: '취업 사진 촬영', sub: '11.28 · 무료', href: '#week' },
    { label: '1:1 문의', sub: '평일 하루 안에 답변', href: '#' }
  ],

  spaces: [
    { id: 1, name: '스터디룸 A', floor: '3층', cap: '4인', img: 'facility/conference-room.jpg', left: 2, use: '스터디 · 회의', hours: '09–22시' },
    { id: 2, name: '세미나실', floor: '4층', cap: '20인', img: 'facility/seminar-room.jpg', left: 2, use: '강의 · 발표 연습', hours: '09–22시' },
    { id: 3, name: '1인 촬영 스튜디오', floor: '5층', cap: '3인', img: 'facility/sound-studio.jpg', left: 1, use: '영상 · 녹음', hours: '10–22시' },
    { id: 4, name: '다목적홀', floor: '2층', cap: '80인', img: 'facility/auditorium.jpg', left: 0, use: '행사 · 공연', hours: '09–21시' },
    { id: 5, name: '코워킹 라운지', floor: '1층', cap: '40석', img: 'facility/coworking.jpg', left: 4, use: '자유석 · 노트북', hours: '09–22시' }
  ],

  /* 이번 주 프로그램 (day: 기준일부터 며칠 뒤) — st: ok 신청 가능 / few 마감 임박 / end 마감 */
  week: [
    { day: 0, time: '19:00', title: '사회초년생 연말정산 미리 보기', place: '4층 세미나실', host: '온누리 세무사회 재능기부', st: 'ok', seats: '12 / 30명' },
    { day: 1, time: '14:00', title: '면접 자기소개 1분 스피치 연습', place: '4층 면접 연습실', host: '청년정책센터 취업팀', st: 'few', seats: '7 / 8명' },
    { day: 1, time: '19:30', title: '동네 러닝 크루 — 온누리천 5km', place: '1층 로비 집결', host: '청년 동아리 지원', st: 'ok', seats: '18 / 40명' },
    { day: 2, time: '19:00', title: '첫 독립 청년 전월세 계약 교실', place: '4층 세미나실', host: '온누리시 주택과', st: 'end', seats: '30 / 30명' },
    { day: 3, time: '10:00', title: '스마트스토어 창업 첫걸음', place: '온라인 생중계', host: '온누리창업진흥원', st: 'ok', seats: '64 / 200명' },
    { day: 5, time: '13:00', title: '취업 사진 무료 촬영의 날', place: '5층 촬영 스튜디오', host: '청년정책센터', st: 'few', seats: '28 / 30명' },
    { day: 5, time: '15:00', title: '청년 마음건강 — 번아웃 이야기 모임', place: '3층 스터디룸 B', host: '온누리시 보건정책과', st: 'ok', seats: '5 / 12명' }
  ],

  programs: [
    { id: 1, field: '주거', title: '청년 월세 한시 지원 (하반기)', amount: '월 20만 원 × 12개월', target: '무주택 · 중위소득 60% 이하 만 19–34세', end: '2026-11-26', seats: 600 },
    { id: 2, field: '금융', title: '청년 내일저축 계좌 2차', amount: '3년 만기 최대 720만 원', target: '일하는 만 19–34세', end: '2026-11-27', seats: 300 },
    { id: 3, field: '창업', title: '청년 창업 첫걸음 사업화 자금', amount: '최대 1,500만 원', target: '창업 3년 이내 만 39세 이하', end: '2026-12-03', seats: 40 },
    { id: 4, field: '일자리', title: '지역 기업 직무 체험 인턴', amount: '시급 11,200원 · 8주', target: '미취업 만 19–29세', end: '2026-12-08', seats: 80 },
    { id: 5, field: '창업', title: '청년 창업 공간 2027 상반기 입주', amount: '사무실 1년 · 관리비 월 5만 원', target: '예비 · 초기 창업 만 39세 이하', end: '2026-12-11', seats: 12 }
  ],

  /* 카드뉴스 · 정책 소식 */
  stories: [
    { id: 1, img: 'news/meeting.jpg', kind: '카드뉴스', title: '월세 지원, 이 서류 3장이면 끝', date: '2026-11-19' },
    { id: 2, img: 'news/forum.jpg', kind: '현장 소식', title: '청년정책 참여단 50명, 내년 정책 12건 제안', date: '2026-11-15' },
    { id: 3, img: 'news/office.jpg', kind: '인터뷰', title: '창업 공간 1기 입주 기업, 1년 뒤 직원 7명이 되기까지', date: '2026-11-08' }
  ],
  notices: [
    { id: 1, pin: true, title: '12월 청년공간 휴관일 안내 (12. 25 · 12. 31)', date: '2026-11-21' },
    { id: 2, title: '청년 월세 한시 지원 서류 보완 요청 대상자 안내', date: '2026-11-20' },
    { id: 3, title: '2027년 청년정책 참여단 모집 결과 발표', date: '2026-11-18' },
    { id: 4, title: '정책 알림 문자 수신 동의 방법 변경 안내', date: '2026-11-10' },
    { id: 5, title: '청년공간 노쇼 3회 시 예약 제한 시행 (12월부터)', date: '2026-11-06' }
  ],

  orgs: [
    { name: '온누리시 일자리정책과', mark: 'job' },
    { name: '온누리 중소기업지원단', mark: 'biz' },
    { name: '청년고용정보원', mark: 'info' },
    { name: '온누리장학재단', mark: 'edu' },
    { name: '온누리창업진흥원', mark: 'start' },
    { name: '온누리 서민금융상담센터', mark: 'fin' }
  ]
};
