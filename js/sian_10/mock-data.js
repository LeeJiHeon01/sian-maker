/* ==========================================================
   mock-data.js — 시안 10(누리골목) 가짜 데이터
   누리시 · 누리시상권활성화재단 · 상권 · 가게 · 사람 이름 · 연락처는 모두 가상이다.
   날짜는 오늘 기준 며칠 뒤(+)/앞(-)으로 적어 두어 언제 열어도 접수중 · 마감임박이 살아 있게 한다.
   ========================================================== */
(function () {
  'use strict';
  const pad = n => String(n).padStart(2, '0');
  const day = n => { const d = new Date(); d.setHours(0, 0, 0, 0); d.setDate(d.getDate() + n); return d.getFullYear() + '-' + pad(d.getMonth() + 1) + '-' + pad(d.getDate()); };

  window.MOCK = {
    // 골목상권 6곳 — x, y: 히어로 지도(0~100) 위 핀 위치
    // hourly: 06–10 · 10–14 · 14–18 · 18–22 · 22–02 시간대별 하루 평균 유동인구(명)
    // mix: 업종 구성(%) 음식점 · 카페 · 소매 · 생활서비스
    districts: [
      { id: 'station', name: '누리역 먹자골목', short: '누리역', x: 30, y: 36, stores: 214, open: 96, visitors: 18420, change: 6.2,
        top: '한식 · 주점', hourly: [1260, 3980, 2870, 6940, 3370], mix: [58, 14, 12, 16], event: '금요 야장 골목 (매주 금 18시)' },
      { id: 'ginkgo', name: '은행나무길 공방거리', short: '은행나무길', x: 58, y: 24, stores: 76, open: 91, visitors: 6310, change: 12.8,
        top: '공방 · 체험', hourly: [210, 1480, 2560, 1730, 330], mix: [18, 27, 33, 22], event: '공방 문 여는 날 (둘째 토)' },
      { id: 'market', name: '누리전통시장', short: '전통시장', x: 44, y: 60, stores: 182, open: 94, visitors: 14870, change: -2.4,
        top: '농수산 · 반찬', hourly: [2940, 5610, 4120, 1890, 310], mix: [31, 6, 52, 11], event: '장보기 배달 무료 (5만 원 이상)' },
      { id: 'river', name: '강변 카페거리', short: '강변', x: 76, y: 52, stores: 58, open: 88, visitors: 9140, change: 9.1,
        top: '카페 · 디저트', hourly: [380, 2210, 3970, 2160, 420], mix: [21, 54, 11, 14], event: '강변 버스킹 (주말 16시)' },
      { id: 'youth', name: '새터 청년몰', short: '청년몰', x: 18, y: 70, stores: 34, open: 82, visitors: 3260, change: 18.5,
        top: '소품 · 간편식', hourly: [90, 840, 1310, 880, 140], mix: [38, 15, 35, 12], event: '청년 사장님 팝업 (이번 달)' },
      { id: 'campus', name: '누리대학로', short: '대학로', x: 64, y: 80, stores: 129, open: 93, visitors: 12650, change: 1.7,
        top: '분식 · 생활서비스', hourly: [740, 3420, 3180, 4290, 1020], mix: [44, 19, 13, 24], event: '시험 기간 야식 할인' }
    ],

    // 가게 — 히어로 검색에 쓰는 목록 (category: food · cafe · retail · service · craft)
    stores: [
      { name: '할매순두부', district: 'station', category: 'food', tag: '아침 7시부터 · 포장 가능' },
      { name: '골목포차 별빛', district: 'station', category: 'food', tag: '금요 야장 참여' },
      { name: '누리역 수제버거', district: 'station', category: 'food', tag: '1인석 있음' },
      { name: '오늘의 원두', district: 'station', category: 'cafe', tag: '테이크아웃 전문' },
      { name: '흙손 도자공방', district: 'ginkgo', category: 'craft', tag: '원데이 클래스' },
      { name: '실과 바늘', district: 'ginkgo', category: 'craft', tag: '자수 · 뜨개 재료' },
      { name: '은행잎 책방', district: 'ginkgo', category: 'retail', tag: '독립출판 · 북토크' },
      { name: '나무결 카페', district: 'ginkgo', category: 'cafe', tag: '반려견 동반' },
      { name: '삼대 방앗간', district: 'market', category: 'retail', tag: '참기름 · 떡' },
      { name: '해오름 반찬', district: 'market', category: 'food', tag: '장보기 배달 가능' },
      { name: '누리 건어물', district: 'market', category: 'retail', tag: '택배 발송' },
      { name: '시장 국밥', district: 'market', category: 'food', tag: '새벽 6시 영업' },
      { name: '물빛 디저트', district: 'river', category: 'cafe', tag: '강 보이는 2층' },
      { name: '리버사이드 베이커리', district: 'river', category: 'cafe', tag: '오전 10시 빵 나옴' },
      { name: '자전거 수리소 바퀴', district: 'river', category: 'service', tag: '공공자전거 점검' },
      { name: '청년상회 모음', district: 'youth', category: 'retail', tag: '청년 작가 소품' },
      { name: '한 그릇 덮밥', district: 'youth', category: 'food', tag: '1인 메뉴' },
      { name: '새터 세탁소', district: 'youth', category: 'service', tag: '수선 당일 가능' },
      { name: '대학로 떡볶이', district: 'campus', category: 'food', tag: '시험 기간 할인' },
      { name: '빨래방 버블', district: 'campus', category: 'service', tag: '24시간' },
      { name: '복사 · 제본 다함', district: 'campus', category: 'service', tag: '밤 11시까지' },
      { name: '캠퍼스 커피', district: 'campus', category: 'cafe', tag: '공부석 많음' }
    ],

    // 소상공인 지원사업 — type: 자금 · 컨설팅 · 판로 · 교육 · 시설
    programs: [
      { id: 1, type: '자금', title: '골목가게 경영안정자금 이자 지원', org: '누리시 일자리경제과', benefit: '대출이자 연 2%p, 최대 2년', start: day(-12), end: day(3) },
      { id: 2, type: '시설', title: '간판 · 출입구 경사로 개선', org: '누리시상권활성화재단', benefit: '공사비 80%, 최대 300만 원', start: day(-5), end: day(18) },
      { id: 3, type: '판로', title: '누리장터 온라인 입점 지원', org: '누리시상권활성화재단', benefit: '상세페이지 촬영 · 수수료 6개월 면제', start: day(-2), end: day(26) },
      { id: 4, type: '컨설팅', title: '1:1 가게 진단 컨설팅 (메뉴 · 원가)', org: '누리 소상공인지원센터', benefit: '전문가 방문 3회, 무료', start: day(-20), end: day(1) },
      { id: 5, type: '교육', title: '사장님 배달앱 · 리뷰 관리 교실', org: '누리 소상공인지원센터', benefit: '4주 저녁반, 수료 시 홍보물 제작', start: day(4), end: day(30) },
      { id: 6, type: '자금', title: '청년 창업 점포 임차료 지원', org: '누리시 청년정책과', benefit: '월 임차료 50%, 최대 6개월', start: day(-30), end: day(-2) },
      { id: 7, type: '판로', title: '전통시장 공동 배송 참여 점포 모집', org: '누리전통시장 상인회', benefit: '배송비 건당 2,000원 지원', start: day(-7), end: day(9) }
    ],

    // 골목 축제 · 이벤트 — kind: 축제 · 장터 · 공연 · 체험
    events: [
      { id: 1, kind: '축제', title: '누리역 겨울 야장 골목', district: 'station', place: '누리역 먹자골목 2길', start: day(5), end: day(7), time: '18:00 – 23:00', note: '포장마차 12곳 · 라이브 공연' },
      { id: 2, kind: '체험', title: '공방 문 여는 날', district: 'ginkgo', place: '은행나무길 공방 9곳', start: day(13), end: day(13), time: '11:00 – 17:00', note: '도자 · 자수 · 가죽 무료 체험' },
      { id: 3, kind: '장터', title: '김장 재료 반짝 장터', district: 'market', place: '누리전통시장 중앙 아케이드', start: day(1), end: day(4), time: '09:00 – 19:00', note: '배추 · 젓갈 공동 할인' },
      { id: 4, kind: '공연', title: '강변 해 질 녘 버스킹', district: 'river', place: '강변 카페거리 수변 무대', start: day(6), end: day(7), time: '16:00 – 18:00', note: '지역 밴드 4팀' },
      { id: 5, kind: '장터', title: '청년 사장님 팝업 마켓', district: 'youth', place: '새터 청년몰 1층 광장', start: day(-3), end: day(10), time: '12:00 – 20:00', note: '청년 점포 18곳 참여' },
      { id: 6, kind: '축제', title: '대학로 시험 끝 야식 페스타', district: 'campus', place: '누리대학로 차 없는 거리', start: day(20), end: day(21), time: '17:00 – 22:00', note: '분식 · 야식 할인 쿠폰' }
    ],

    // 이번 주 동네 쿠폰 — left: 남은 수량, total: 발행 수량
    coupons: [
      { id: 'c1', store: '오늘의 원두', district: 'station', offer: '아메리카노 1+1', cond: '평일 14시 이전', left: 38, total: 100, until: day(6) },
      { id: 'c2', store: '흙손 도자공방', district: 'ginkgo', offer: '원데이 클래스 20%', cond: '2인 이상 예약', left: 6, total: 30, until: day(12) },
      { id: 'c3', store: '해오름 반찬', district: 'market', offer: '3만 원 이상 3,000원', cond: '장보기 배달 포함', left: 72, total: 150, until: day(4) },
      { id: 'c4', store: '물빛 디저트', district: 'river', offer: '조각 케이크 무료', cond: '음료 2잔 이상', left: 0, total: 50, until: day(2) },
      { id: 'c5', store: '한 그릇 덮밥', district: 'youth', offer: '곱빼기 무료', cond: '매장 식사', left: 19, total: 60, until: day(9) },
      { id: 'c6', store: '대학로 떡볶이', district: 'campus', offer: '세트 1,500원 할인', cond: '학생증 제시', left: 54, total: 120, until: day(15) }
    ],

    notices: [
      { tag: '공지', title: '연말 골목상권 상품권 가맹점 추가 모집 안내', date: day(-1), isNew: true },
      { tag: '안내', title: '누리역 먹자골목 야간 보행로 공사(12월) 통행 안내', date: day(-3), isNew: true },
      { tag: '결과', title: '2분기 간판 개선 지원 대상 점포 선정 결과', date: day(-9) },
      { tag: '공지', title: '상권 분석 데이터 월간 갱신 일정 변경', date: day(-15) }
    ],
    resources: [
      { tag: '자료', title: '누리시 골목상권 3분기 동향 보고서 (PDF)', date: day(-6), isNew: true },
      { tag: '양식', title: '경영안정자금 이자 지원 신청서 · 제출 서류 목록', date: day(-12) },
      { tag: '자료', title: '배달앱 수수료 비교표 (2026년 11월 기준)', date: day(-18) },
      { tag: '양식', title: '상인회 공동 행사 지원 사업계획서 양식', date: day(-25) }
    ]
  };
})();
