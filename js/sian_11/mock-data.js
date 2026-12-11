/* js/sian_11/mock-data.js — 시안 11(온누리청년정책센터) 가상 데이터 (window.MOCK). 기관 · 사람 · 연락처는 모두 가상 */
window.MOCK = {
  today: '2026-11-23',   // D-day 계산 기준일 (시안이 날짜에 따라 바뀌지 않도록 고정)

  fields: [
    { id: 'job', name: '일자리' },
    { id: 'house', name: '주거' },
    { id: 'startup', name: '창업' },
    { id: 'money', name: '복지 · 금융' },
    { id: 'culture', name: '문화 · 교육' }
  ],

  /* 청년정책: region 'all'이면 온누리시 전체, 아니면 해당 구 거주자만 */
  policies: [
    { id: 1, field: 'job', title: '청년 첫 일자리 정착 지원금', org: '온누리시 일자리정책과', ages: [19, 34], region: 'all', support: '6개월 근속 시 월 50만 원 · 최대 300만 원', start: '2026-11-03', end: '2026-11-28' },
    { id: 2, field: 'job', title: '구직 청년 면접 정장 대여', org: '온누리청년정책센터', ages: [19, 39], region: 'all', support: '정장 · 구두 3일 무료 대여, 연 3회', start: '2026-01-02', end: '2026-12-31' },
    { id: 3, field: 'job', title: '지역 기업 직무 체험 인턴', org: '온누리 중소기업지원단', ages: [19, 29], region: 'all', support: '8주 체험 · 주 20시간 · 시급 11,200원', start: '2026-11-17', end: '2026-12-08' },
    { id: 4, field: 'house', title: '청년 월세 한시 지원', org: '온누리시 주택과', ages: [19, 34], region: 'all', support: '월 최대 20만 원 · 12개월', start: '2026-11-10', end: '2026-11-26' },
    { id: 5, field: 'house', title: '전세보증금 반환보증료 지원', org: '온누리시 주택과', ages: [19, 39], region: 'all', support: '보증료 전액 · 최대 40만 원', start: '2026-03-02', end: '2026-12-20' },
    { id: 6, field: 'house', title: '동구 청년 이사비 지원', org: '온누리시 동구청', ages: [19, 39], region: 'east', support: '이사 · 중개수수료 최대 40만 원', start: '2026-11-01', end: '2026-12-15' },
    { id: 7, field: 'startup', title: '청년 창업 첫걸음 사업화 자금', org: '온누리창업진흥원', ages: [19, 39], region: 'all', support: '시제품 · 마케팅비 최대 1,500만 원', start: '2026-11-12', end: '2026-12-03' },
    { id: 8, field: 'startup', title: '청년 창업 공간 입주 (2027 상반기)', org: '온누리청년정책센터', ages: [19, 39], region: 'all', support: '독립 사무실 1년 · 관리비 월 5만 원', start: '2026-11-20', end: '2026-12-11' },
    { id: 9, field: 'money', title: '청년 내일저축 계좌 (2차)', org: '온누리시 복지정책과', ages: [19, 34], region: 'all', support: '월 10만 원 저축 시 시가 10만 원 추가 적립', start: '2026-11-16', end: '2026-11-27' },
    { id: 10, field: 'money', title: '청년 마음건강 상담 바우처', org: '온누리시 보건정책과', ages: [19, 34], region: 'all', support: '전문 상담 10회 · 본인 부담 10%', start: '2026-01-02', end: '2026-12-31' },
    { id: 11, field: 'culture', title: '청년 문화예술 패스', org: '온누리문화재단', ages: [19, 24], region: 'all', support: '공연 · 전시 관람비 연 15만 원', start: '2026-10-01', end: '2026-11-30' },
    { id: 12, field: 'culture', title: '자격증 응시료 지원', org: '온누리청년정책센터', ages: [19, 34], region: 'all', support: '국가기술자격 응시료 연 3회 · 최대 10만 원', start: '2026-02-01', end: '2026-12-10' },
    { id: 13, field: 'job', title: '서구 청년 취업 컨설팅 6회', org: '온누리시 서구청', ages: [19, 34], region: 'west', support: '1:1 자기소개서 · 모의면접 6회', start: '2026-11-04', end: '2026-12-02' },
    { id: 14, field: 'money', title: '청년 신용회복 상담', org: '온누리 서민금융상담센터', ages: [19, 39], region: 'all', support: '채무조정 상담 · 소액 생계자금 연계', start: '2026-01-02', end: '2026-12-31' }
  ],

  regions: [
    { id: 'all', name: '온누리시 전체' }, { id: 'east', name: '동구' }, { id: 'west', name: '서구' },
    { id: 'south', name: '남구' }, { id: 'north', name: '북구' }, { id: 'center', name: '중구' }
  ],

  /* 지원사업 모집 (슬라이드 카드) */
  programs: [
    { id: 1, field: 'startup', title: '청년 창업 첫걸음 사업화 자금', amount: '최대 1,500만 원', target: '온누리시 거주 · 창업 3년 이내 만 39세 이하', end: '2026-12-03', seats: 40, applied: 112 },
    { id: 2, field: 'house', title: '청년 월세 한시 지원 (하반기)', amount: '월 20만 원 × 12개월', target: '무주택 · 중위소득 60% 이하 만 19~34세', end: '2026-11-26', seats: 600, applied: 1420 },
    { id: 3, field: 'job', title: '지역 기업 직무 체험 인턴', amount: '시급 11,200원 · 8주', target: '미취업 만 19~29세', end: '2026-12-08', seats: 80, applied: 57 },
    { id: 4, field: 'money', title: '청년 내일저축 계좌 2차', amount: '3년 만기 최대 720만 원', target: '일하는 만 19~34세 · 소득 기준 충족', end: '2026-11-27', seats: 300, applied: 288 },
    { id: 5, field: 'culture', title: '겨울방학 청년 해외 연수', amount: '항공 · 숙박 70% 지원', target: '온누리시 대학 재학 · 휴학생', end: '2026-12-12', seats: 30, applied: 18 },
    { id: 6, field: 'startup', title: '청년 창업 공간 2027 상반기 입주', amount: '사무실 1년 · 관리비 월 5만 원', target: '예비 · 초기 창업 만 39세 이하', end: '2026-12-11', seats: 12, applied: 9 }
  ],

  /* 청년공간 · 오늘 시간대 예약 상태: ok 가능 / few 1자리 / end 마감 */
  spaces: [
    { id: 1, name: '스터디룸 A', floor: '3층', cap: '4인', slots: ['end', 'ok', 'few', 'ok'] },
    { id: 2, name: '스터디룸 B', floor: '3층', cap: '6인', slots: ['end', 'end', 'ok', 'ok'] },
    { id: 3, name: '세미나실', floor: '4층', cap: '20인', slots: ['ok', 'end', 'end', 'ok'] },
    { id: 4, name: '면접 연습실', floor: '4층', cap: '2인', slots: ['few', 'ok', 'end', 'end'] },
    { id: 5, name: '1인 촬영 스튜디오', floor: '5층', cap: '3인', slots: ['end', 'end', 'end', 'few'] },
    { id: 6, name: '공유 주방', floor: '1층', cap: '10인', slots: ['ok', 'ok', 'few', 'end'] }
  ],
  slotTimes: ['09:00–12:00', '13:00–16:00', '16:00–19:00', '19:00–22:00'],

  notices: [
    { id: 1, pin: true, title: '12월 청년공간 휴관일 안내 (12. 25 · 12. 31)', date: '2026-11-21' },
    { id: 2, pin: true, title: '청년 월세 한시 지원 서류 보완 요청 대상자 안내', date: '2026-11-20' },
    { id: 3, title: '2027년 청년정책 참여단 50명 모집 결과 발표', date: '2026-11-18' },
    { id: 4, title: '청년 창업 첫걸음 사업화 자금 온라인 설명회 다시보기', date: '2026-11-14' },
    { id: 5, title: '정책 알림 문자 수신 동의 방법 변경 안내', date: '2026-11-10' }
  ],
  events: [
    { id: 1, title: '취업 사진 무료 촬영의 날', date: '2026-11-28', place: '5층 촬영 스튜디오', kind: '행사' },
    { id: 2, title: '첫 독립 청년을 위한 전월세 계약 교실', date: '2026-12-02', place: '4층 세미나실', kind: '교육' },
    { id: 3, title: '청년 정책 토크 — 내 돈 관리 첫걸음', date: '2026-12-05', place: '온라인 생중계', kind: '강연' },
    { id: 4, title: '연말 청년 네트워킹 파티', date: '2026-12-19', place: '1층 라운지', kind: '모임' }
  ],
  resources: [
    { id: 1, title: '2026 온누리 청년정책 안내서 (전체판)', date: '2026-11-19', file: 'PDF · 8.2MB' },
    { id: 2, title: '청년 월세 지원 신청서 · 서약서 서식', date: '2026-11-10', file: 'HWP · 64KB' },
    { id: 3, title: '청년 창업 사업계획서 작성 예시', date: '2026-11-07', file: 'DOCX · 210KB' },
    { id: 4, title: '카드뉴스 — 사회초년생 연말정산 체크리스트', date: '2026-11-03', file: 'PNG 8장' }
  ],

  /* 정책 달력: 이번 달 마감 · 행사 날짜 (day: 일자) */
  calendar: { year: 2026, month: 11, marks: { 26: '월세 지원 마감', 27: '내일저축 마감', 28: '첫 일자리 지원금 마감 · 취업 사진의 날', 30: '문화예술 패스 마감' } }
};
