/* js/sian_12/mock-data.js — 시안 12 가상 데이터 (window.MOCK). 기관 · 사람 · 연락처는 모두 가상 */
window.MOCK = {
  today: '2026-11-29',

  centers: [
    { key: 'hb', name: '한빛 생활문화센터', short: '한빛', area: '중구', addr: '중구 문화로 12', way: '한빛역 2번 출구 걸어서 5분', hours: '09:00–22:00', open: true, spaces: 9, free: 4, tel: '042-610-7100' },
    { key: 'eh', name: '은하강 생활문화센터', short: '은하강', area: '서구', addr: '서구 강변북로 208', way: '강변공원 정류장 앞 · 주차 40대', hours: '10:00–22:00', open: true, spaces: 7, free: 2, tel: '042-610-7200' },
    { key: 'sm', name: '솔뫼 생활문화센터', short: '솔뫼', area: '북구', addr: '북구 솔뫼길 31', way: '솔뫼초등학교 건너편 · 마을버스 7번', hours: '09:00–21:00', open: false, spaces: 6, free: 3, tel: '042-610-7300' }
  ],

  /* 층 도면: 방 위치는 판 안 % (x, y, w, h). st: ok 대관 가능 · full 오늘 마감 · none 대관 안 함(통로 · 사무실) */
  floors: {
    hb: [
      { key: 'B1', name: '지하 1층', rooms: [
        { id: 'hb-b1', name: '밴드 연습실 A', x: 3, y: 6, w: 30, h: 50, st: 'ok', kind: '연습실', area: '42㎡', cap: '8명', fee: '시간당 4,000원', gear: '드럼 · 앰프 3대 · 키보드', free: ['14:00', '16:00', '20:00'], img: 'culture/mic.jpg' },
        { id: 'hb-b2', name: '밴드 연습실 B', x: 35, y: 6, w: 28, h: 50, st: 'full', kind: '연습실', area: '36㎡', cap: '6명', fee: '시간당 4,000원', gear: '드럼 · 앰프 2대', free: [], img: 'culture/mic.jpg' },
        { id: 'hb-b3', name: '녹음실', x: 65, y: 6, w: 32, h: 50, st: 'ok', kind: '스튜디오', area: '28㎡', cap: '4명', fee: '시간당 8,000원', gear: '마이크 4대 · 오디오 인터페이스', free: ['19:00'], img: 'culture/mic.jpg' },
        { id: 'hb-bx', name: '계단 · 기계실', x: 3, y: 62, w: 94, h: 32, st: 'none' }
      ] },
      { key: '2F', name: '2층', rooms: [
        { id: 'hb-21', name: '다목적홀', x: 3, y: 6, w: 58, h: 88, st: 'ok', kind: '공연장', area: '310㎡', cap: '280석', fee: '시간당 30,000원', gear: '무대 조명 · 음향 · 그랜드 피아노', free: ['10:00', '13:00'], img: 'culture/strings.jpg' },
        { id: 'hb-22', name: '분장실', x: 63, y: 6, w: 34, h: 40, st: 'full', kind: '부대 공간', area: '24㎡', cap: '10명', fee: '다목적홀 대관 시 무료', gear: '거울 · 옷걸이', free: [], img: 'culture/stage-curtain.jpg' },
        { id: 'hb-2x', name: '로비 · 화장실', x: 63, y: 50, w: 34, h: 44, st: 'none' }
      ] },
      { key: '3F', name: '3층', rooms: [
        { id: 'hb-31', name: '도자 공방', x: 3, y: 6, w: 44, h: 54, st: 'ok', kind: '공방', area: '66㎡', cap: '14명', fee: '시간당 10,000원', gear: '물레 6대 · 전기 가마', free: ['10:00', '13:00', '15:00'], img: 'culture/ceramics.jpg' },
        { id: 'hb-32', name: '미술실', x: 49, y: 6, w: 48, h: 54, st: 'ok', kind: '강의실', area: '58㎡', cap: '20명', fee: '시간당 8,000원', gear: '이젤 20개 · 개수대', free: ['18:00'], img: 'culture/brushes.jpg' },
        { id: 'hb-3x', name: '복도 갤러리', x: 3, y: 66, w: 94, h: 28, st: 'none' }
      ] }
    ],
    eh: [
      { key: '1F', name: '1층', rooms: [
        { id: 'eh-11', name: '강변홀', x: 3, y: 6, w: 54, h: 88, st: 'full', kind: '공연장', area: '220㎡', cap: '160석', fee: '시간당 24,000원', gear: '음향 · 조명 · 업라이트 피아노', free: [], img: 'culture/trumpet.jpg' },
        { id: 'eh-12', name: '갤러리', x: 59, y: 6, w: 38, h: 50, st: 'none' },
        { id: 'eh-13', name: '카페 · 안내', x: 59, y: 60, w: 38, h: 34, st: 'none' }
      ] },
      { key: '2F', name: '2층', rooms: [
        { id: 'eh-21', name: '합주실', x: 3, y: 6, w: 34, h: 56, st: 'ok', kind: '연습실', area: '48㎡', cap: '10명', fee: '시간당 5,000원', gear: '드럼 · 앰프 · 보면대 10개', free: ['13:00', '21:00'], img: 'culture/trumpet.jpg' },
        { id: 'eh-22', name: '세미나실', x: 39, y: 6, w: 28, h: 56, st: 'ok', kind: '강의실', area: '40㎡', cap: '24명', fee: '시간당 6,000원', gear: '빔프로젝터 · 화이트보드', free: ['10:00', '15:00'], img: 'culture/hall-event.jpg' },
        { id: 'eh-23', name: '춤 연습실', x: 69, y: 6, w: 28, h: 56, st: 'full', kind: '연습실', area: '62㎡', cap: '15명', fee: '시간당 6,000원', gear: '전면 거울 · 바 · 스피커', free: [], img: 'culture/hall-event.jpg' },
        { id: 'eh-2x', name: '복도 · 화장실', x: 3, y: 68, w: 94, h: 26, st: 'none' }
      ] }
    ],
    sm: [
      { key: 'B1', name: '지하 1층', rooms: [
        { id: 'sm-b1', name: '소극장', x: 3, y: 6, w: 62, h: 88, st: 'ok', kind: '공연장', area: '130㎡', cap: '90석', fee: '시간당 18,000원', gear: '블랙박스 무대 · 조명 24기', free: ['10:00'], img: 'culture/stage-curtain.jpg' },
        { id: 'sm-b2', name: '대기실', x: 67, y: 6, w: 30, h: 44, st: 'ok', kind: '부대 공간', area: '20㎡', cap: '8명', fee: '소극장 대관 시 무료', gear: '거울 · 옷걸이', free: ['10:00'], img: 'culture/stage-curtain.jpg' },
        { id: 'sm-bx', name: '계단', x: 67, y: 54, w: 30, h: 40, st: 'none' }
      ] },
      { key: '1F', name: '1층', rooms: [
        { id: 'sm-11', name: '어린이 창작실', x: 3, y: 6, w: 46, h: 56, st: 'ok', kind: '강의실', area: '52㎡', cap: '16명', fee: '시간당 6,000원', gear: '낮은 책상 · 개수대', free: ['14:00', '16:00'], img: 'culture/brushes.jpg' },
        { id: 'sm-12', name: '동아리방', x: 51, y: 6, w: 46, h: 56, st: 'full', kind: '모임방', area: '30㎡', cap: '12명', fee: '시간당 3,000원', gear: '회의 탁자 · TV', free: [], img: 'culture/gallery.jpg' },
        { id: 'sm-1x', name: '로비 전시 · 안내', x: 3, y: 68, w: 94, h: 26, st: 'none' }
      ] }
    ]
  },

  /* 공연: close = 예매 마감일, left = 남은 좌석 */
  shows: [
    { id: 1, title: '한빛 시민합창단 송년 음악회', genre: '합창', center: 'hb', date: '2026-12-06', time: '17:00', place: '2층 다목적홀', price: '무료 · 예매 필수', seats: 280, left: 12, close: '2026-12-04', img: 'culture/strings.jpg' },
    { id: 2, title: '연극 〈마지막 손님〉', genre: '연극', center: 'sm', date: '2026-12-13', time: '19:00', place: '지하 1층 소극장', price: '전석 8,000원', seats: 90, left: 0, close: '2026-12-12', img: 'culture/stage-curtain.jpg' },
    { id: 3, title: '은하강 재즈 나이트 〈겨울 트럼펫〉', genre: '재즈', center: 'eh', date: '2026-12-12', time: '19:30', place: '1층 강변홀', price: '전석 10,000원', seats: 160, left: 41, close: '2026-12-11', img: 'culture/trumpet.jpg' },
    { id: 4, title: '실내악 시리즈 Ⅳ 〈브람스의 저녁〉', genre: '클래식', center: 'hb', date: '2026-12-19', time: '19:30', place: '2층 다목적홀', price: '전석 15,000원', seats: 280, left: 96, close: '2026-12-18', img: 'culture/strings.jpg' },
    { id: 5, title: '가족 인형극 〈눈 오는 날의 우체부〉', genre: '가족극', center: 'sm', date: '2026-12-20', time: '11:00 · 14:00', place: '지하 1층 소극장', price: '어린이 5,000원 · 보호자 무료', seats: 90, left: 23, close: '2026-12-01', img: 'culture/stage-curtain.jpg' },
    { id: 6, title: '동네 밴드 경연 〈은하강 스테이지〉 결선', genre: '대중음악', center: 'eh', date: '2026-12-27', time: '18:00', place: '1층 강변홀', price: '무료 · 선착순 예매', seats: 160, left: 118, close: '2026-12-24', img: 'culture/mic.jpg' }
  ],

  exhibitions: [
    { id: 1, title: '은하강 주민 사진전 〈강을 건너는 집〉', center: 'eh', start: '2026-11-20', end: '2026-12-31', place: '1층 갤러리', desc: '강변 재개발로 이사를 앞둔 주민 41명이 1년 동안 찍은 집과 골목 사진 120점. 토요일 15시 작가와의 대화.', img: 'culture/gallery.jpg' },
    { id: 2, title: '생활공예 동아리 연합전 〈손의 계절〉', center: 'hb', start: '2026-12-03', end: '2026-12-24', place: '3층 공방 복도 갤러리', desc: '도자 · 목공 · 매듭 동아리 6곳의 1년 작업.', img: 'culture/ceramics.jpg' },
    { id: 3, title: '어린이 그림일기 전시 〈우리 동네 겨울〉', center: 'sm', start: '2026-12-10', end: '2027-01-15', place: '1층 로비', desc: '솔뫼동 초등학생 그림일기 80점.', img: 'culture/brushes.jpg' }
  ],

  /* 행사 달력 (공연 · 전시 · 강좌 · 행사) */
  events: [
    { date: '2026-12-01', type: 'event', title: '1분기 문화강좌 수강 신청 시작', center: 'hb', time: '10:00' },
    { date: '2026-12-03', type: 'exhi', title: '〈손의 계절〉 전시 개막', center: 'hb', time: '14:00' },
    { date: '2026-12-05', type: 'event', title: '작가와의 대화 — 〈강을 건너는 집〉', center: 'eh', time: '15:00' },
    { date: '2026-12-06', type: 'show', title: '한빛 시민합창단 송년 음악회', center: 'hb', time: '17:00' },
    { date: '2026-12-06', type: 'class', title: '물레 도자 공개 수업', center: 'hb', time: '13:00' },
    { date: '2026-12-10', type: 'exhi', title: '〈우리 동네 겨울〉 전시 개막', center: 'sm', time: '10:00' },
    { date: '2026-12-12', type: 'show', title: '은하강 재즈 나이트 〈겨울 트럼펫〉', center: 'eh', time: '19:30' },
    { date: '2026-12-12', type: 'event', title: '작가와의 대화 — 〈강을 건너는 집〉', center: 'eh', time: '15:00' },
    { date: '2026-12-13', type: 'show', title: '연극 〈마지막 손님〉', center: 'sm', time: '19:00' },
    { date: '2026-12-16', type: 'event', title: '2027 상반기 대관 신청 접수', center: 'hb', time: '09:00' },
    { date: '2026-12-19', type: 'show', title: '실내악 시리즈 Ⅳ 〈브람스의 저녁〉', center: 'hb', time: '19:30' },
    { date: '2026-12-20', type: 'show', title: '가족 인형극 〈눈 오는 날의 우체부〉', center: 'sm', time: '11:00' },
    { date: '2026-12-20', type: 'class', title: '수채화 강좌 수료 전시', center: 'sm', time: '10:00' },
    { date: '2026-12-24', type: 'exhi', title: '〈손의 계절〉 전시 마지막 날', center: 'hb', time: '18:00' },
    { date: '2026-12-27', type: 'show', title: '동네 밴드 경연 〈은하강 스테이지〉 결선', center: 'eh', time: '18:00' },
    { date: '2026-12-30', type: 'event', title: '연말 휴관 안내 (12.31–1.1)', center: 'hb', time: '종일' },
    { date: '2026-11-29', type: 'exhi', title: '〈강을 건너는 집〉 전시 중', center: 'eh', time: '10:00–20:00' },
    { date: '2027-01-06', type: 'class', title: '1분기 문화강좌 개강', center: 'hb', time: '19:00' }
  ],

  courses: [
    { id: 1, title: '물레로 빚는 생활 도자 기초', field: 'craft', day: '화', time: '19:00–21:00', center: 'hb', weeks: 8, start: '2027-01-05', fee: '재료비 60,000원', cap: 12, left: 3, teacher: '박○원 도예가', img: 'culture/ceramics.jpg' },
    { id: 2, title: '수채화로 그리는 동네 풍경', field: 'craft', day: '토', time: '10:00–12:00', center: 'sm', weeks: 6, start: '2027-01-09', fee: '40,000원', cap: 15, left: 7, teacher: '이○솔 화가', img: 'culture/brushes.jpg' },
    { id: 3, title: '직장인 재즈 트럼펫 입문', field: 'music', day: '수', time: '19:30–21:00', center: 'eh', weeks: 10, start: '2027-01-06', fee: '50,000원 · 악기 대여', cap: 10, left: 0, teacher: '정○호 연주자', img: 'culture/trumpet.jpg' },
    { id: 4, title: '시민 현악 앙상블 (오디션)', field: 'music', day: '금', time: '19:00–21:30', center: 'hb', weeks: 12, start: '2027-01-08', fee: '무료', cap: 20, left: 6, teacher: '한○경 지휘자', img: 'culture/strings.jpg' },
    { id: 5, title: '생활 연극 워크숍 〈내 이야기 무대〉', field: 'body', day: '목', time: '19:00–21:00', center: 'sm', weeks: 8, start: '2027-01-07', fee: '30,000원', cap: 16, left: 9, teacher: '최○나 연출가', img: 'culture/stage-curtain.jpg' },
    { id: 6, title: '동네를 기록하는 글쓰기', field: 'write', day: '월', time: '10:00–12:00', center: 'eh', weeks: 6, start: '2027-01-04', fee: '무료', cap: 18, left: 11, teacher: '윤○희 작가', img: 'culture/gallery.jpg' }
  ],
  fields: [
    { key: 'craft', name: '미술 · 공예' },
    { key: 'music', name: '음악' },
    { key: 'body', name: '연극 · 몸' },
    { key: 'write', name: '인문 · 글쓰기' }
  ],

  magazine: [
    { id: 1, kind: '인터뷰', title: '밤 9시, 도자 공방의 불은 꺼지지 않는다', sub: '물레 강좌 7년 차 박○원 도예가가 말하는 "수강생이 동아리가 되는 순간"', date: '2026-11-24', img: 'culture/ceramics.jpg' },
    { id: 2, kind: '기사', title: '재즈 나이트 3년, 객석 절반은 단골', sub: '은하강 강변홀 예매 기록으로 본 관객 이야기', date: '2026-11-17', img: 'culture/trumpet.jpg' },
    { id: 3, kind: '현장', title: '인형극 연습실에서 보낸 토요일', sub: '솔뫼센터 소극장, 공연 3주 전', date: '2026-11-10', img: 'culture/stage-curtain.jpg' },
    { id: 4, kind: '기사', title: '1월부터 연습실 대관이 밤 10시까지 늘어납니다', sub: '한빛 · 은하강 센터 평일 운영 시간 변경', date: '2026-11-03' }
  ],

  reviews: [
    { quote: '퇴근하고 들르는 도자 수업이 일주일 중 가장 조용한 두 시간이에요. 첫 그릇은 삐뚤었지만 지금은 매일 아침 그 그릇에 밥을 담습니다.', by: '물레 도자 기초 수강생 김○아', where: '한빛 생활문화센터' },
    { quote: '아이와 처음 본 인형극이었는데, 끝나고 배우들이 인형 움직이는 법을 직접 보여 줘서 집에 와서도 한참 따라 했어요.', by: '가족 인형극 관객 박○준', where: '솔뫼 생활문화센터' },
    { quote: '밴드 연습실을 시간당 4천 원에 빌릴 수 있어서 동네 친구들과 3년째 매주 화요일에 모입니다. 올해는 경연 결선에도 올랐어요.', by: '연습실 대관 이용자 이○현', where: '은하강 생활문화센터' },
    { quote: '사진전에 우리 집 골목이 걸린 걸 보고 이웃들이 다 같이 와서 사진을 찍었어요. 이사 가기 전에 남길 수 있어서 다행입니다.', by: '주민 사진전 참여 작가 정○숙', where: '은하강 생활문화센터' }
  ],

  notices: [
    { id: 1, pin: true, cat: '대관', title: '2027년 상반기 정기 대관 신청 안내 (12.16–12.26 접수)', date: '2026-11-26' },
    { id: 2, pin: true, cat: '강좌', title: '2027년 1분기 문화강좌 수강생 모집 — 12월 1일 오전 10시 시작', date: '2026-11-25' },
    { id: 3, pin: false, cat: '공연', title: '〈마지막 손님〉 전석 매진 및 취소표 안내', date: '2026-11-23' },
    { id: 4, pin: false, cat: '운영', title: '연말 휴관 안내 (12월 31일 – 1월 1일, 3개 센터 공통)', date: '2026-11-20' },
    { id: 5, pin: false, cat: '채용', title: '솔뫼 생활문화센터 기간제 공연 기술 인력 채용 공고', date: '2026-11-18' }
  ]
};
