/* 시안 17 상권닥터 — 화면에 그릴 예시 데이터 (window.MOCK)
   A9 · A10 · A11 · 범어역 사무실 · 통매매 · 만촌역 오피스텔 · 달빛커피는 화면설계서 ver3.0 예시 값 그대로.
   설계서가 회색 자리로 남긴 칸(순위 2~8위, 추천 · 최신 · 후기 나머지)은 같은 형식의 자리 값이다. */
window.MOCK = {
  rankPeriod: '11. 2. ~ 11. 8.',
  rank: [
    { brand: '달빛커피', cate: '카페', move: 'up', step: 2 },
    { brand: '소담베이커리', cate: '베이커리', move: 'up', step: 1 },
    { brand: '바로버거', cate: '패스트푸드', move: 'same', step: 0 },
    { brand: '한상정식', cate: '일반음식점', move: 'down', step: 1 },
    { brand: '골목포차', cate: '술집창업', move: 'up', step: 3 },
    { brand: '하루24', cate: '마트&편의점', move: 'same', step: 0 },
    { brand: '바삭치킨', cate: '배달전문점', move: 'down', step: 2 },
    { brand: '코인노래방 온', cate: '오락&시설', move: 'up', step: 1 }
  ],

  frCate: [
    { key: 'all', name: '프랜차이즈 전체', ic: 'bx-grid-alt' },
    { key: 'cafe', name: '카페', ic: 'bx-coffee-togo' },
    { key: 'bakery', name: '베이커리', ic: 'bx-baguette' },
    { key: 'fast', name: '패스트푸드', ic: 'bxs-pizza' },
    { key: 'meal', name: '일반음식점', ic: 'bx-bowl-rice' },
    { key: 'pub', name: '술집창업', ic: 'bx-beer' },
    { key: 'special', name: '특수상권', ic: 'bx-buildings' },
    { key: 'delivery', name: '배달전문점', ic: 'bx-package' },
    { key: 'mart', name: '마트&편의점', ic: 'bx-cart' },
    { key: 'leisure', name: '오락&시설', ic: 'bx-joystick' },
    { key: 'new', name: '신규창업', ic: 'bx-store-alt' }
  ],
  reType: [
    { key: 'all', name: '부동산 전체', ic: 'bx-grid-alt', group: '' },
    { key: 'shop', name: '상가', ic: 'bx-store', group: '상업용' },
    { key: 'office', name: '사무실', ic: 'bx-briefcase', group: '상업용' },
    { key: 'factory', name: '공장/창고', ic: 'bx-cube', group: '상업용' },
    { key: 'land', name: '토지', ic: 'bx-landscape', group: '상업용' },
    { key: 'apt', name: '아파트', ic: 'bx-building', group: '주거용' },
    { key: 'villa', name: '빌라', ic: 'bx-building-house', group: '주거용' },
    { key: 'officetel', name: '오피스텔', ic: 'bx-hotel', group: '주거용' },
    { key: 'oneroom', name: '원룸', ic: 'bx-bed', group: '주거용' },
    { key: 'house', name: '단독/다가구/전원주택/상가주택', ic: 'bx-home', group: '주거용' }
  ],

  /* 프랜차이즈 카드 (상가모아형): 권리금 → 헤드라인 → [번호] 시 | 업종 */
  frRec: [
    { id: 'A9', img: 'store/cafe-counter.jpg', badges: ['talk', 'urgent'], premium: '1억2,000만',
      sales: '3,600만', profit: '802만', rate: '22%', title: '범어동 오피스 상권 테이크아웃 커피 · 달빛커피 양도, 즉시 인수',
      costLbl: '인수비용', cost: '1억 8,000만 ~ 1억 9,000만', city: '대구광역시', cate: '카페' },
    { id: 'A11', img: 'store/cafe-interior.jpg', badges: ['deal', 'new_open'], premium: '무권리', fresh: true,
      deposit: '3,000만', rent: '180만', expect: '2,800만', title: '범어역 신축 1층 · 달빛커피 신규 출점 자리',
      costLbl: '창업비용', cost: '1억 1,000만 ~ 1억 2,500만', city: '대구광역시', cate: '카페' },
    { id: 'A14', img: 'store/bakery.jpg', badges: ['deal'], premium: '8,000만',
      sales: '4,200만', profit: '760만', rate: '18%', title: '동성로 대학가 소담베이커리 양도 · 오븐 설비 포함',
      costLbl: '인수비용', cost: '1억 3,500만 ~ 1억 4,000만', city: '대구광역시', cate: '베이커리' },
    { id: 'A17', img: 'store/burger.jpg', badges: ['deal'], premium: '5,500만',
      sales: '2,900만', profit: '580만', rate: '20%', title: '구미 인동 먹자골목 바로버거 · 배달 비중 40%',
      costLbl: '인수비용', cost: '9,000만 ~ 9,800만', city: '구미시', cate: '패스트푸드' }
  ],

  /* 부동산 카드: 유형 · 거래 · 제목 · 가격 · 지역 · 면적 · 층 */
  reRec: [
    { id: 'A10', img: 'store/storefront.jpg', badges: ['deal', 'urgent'], type: '상가', trade: '월세',
      title: '범어네거리 대로변 1층 코너 상가', price: [['보증금', '3,000만'], ['월세', '150만']],
      area: '수성구 범어동', size: '전용 20평(66.1㎡)', floor: '1층 / 6층' },
    { id: 'R21', img: 'store/office.jpg', badges: ['deal'], type: '사무실', trade: '월세',
      title: '범어역 도보 3분 2층 사무실', price: [['보증금', '2,000만'], ['월세', '110만']],
      area: '수성구 범어동', size: '전용 25평(82.6㎡)', floor: '2층 / 5층' },
    { id: 'R22', img: 'store/building.jpg', badges: ['deal'], type: '상가건물', trade: '매매',
      title: '범어동 대로변 6층 근린상가 건물 통매매', price: [['매매가', '12억']], yield: '연 5.2%',
      area: '수성구 범어동', size: '대지 85평 · 연면적 300평', floor: '지상 6층' },
    { id: 'R25', img: 'store/shop.jpg', badges: ['deal'], type: '상가', trade: '월세',
      title: '들안길 먹거리타운 2층 통상가', price: [['보증금', '5,000만'], ['월세', '260만']],
      area: '수성구 두산동', size: '전용 48평(158.7㎡)', floor: '2층 / 3층' }
  ],

  latestFr: [
    { id: 'A31', img: 'store/coffee-shop.jpg', badges: ['deal', 'new'], premium: '4,500만',
      sales: '2,300만', profit: '510만', rate: '22%', title: '경산 영남대 정문 앞 테이크아웃 카페 양도',
      costLbl: '인수비용', cost: '7,800만 ~ 8,200만', city: '경산시', cate: '카페' },
    { id: 'A32', img: 'store/restaurant.jpg', badges: ['deal', 'new'], premium: '7,000만',
      sales: '5,100만', profit: '920만', rate: '18%', title: '동대구역 오피스가 한상정식 점심 회전 4회전',
      costLbl: '인수비용', cost: '1억 2,000만 ~ 1억 3,000만', city: '대구광역시', cate: '일반음식점' },
    { id: 'A33', img: 'store/pizza.jpg', badges: ['deal', 'new'], premium: '3,000만',
      sales: '2,600만', profit: '470만', rate: '18%', title: '칠곡 석적 신도시 배달 피자 · 포장 30%',
      costLbl: '인수비용', cost: '6,500만 ~ 7,000만', city: '칠곡군', cate: '배달전문점' },
    { id: 'A34', img: 'store/cafe-bar.jpg', badges: ['deal', 'new'], premium: '9,000만',
      sales: '3,800만', profit: '690만', rate: '18%', title: '김광석길 골목포차 · 주말 매출 60%',
      costLbl: '인수비용', cost: '1억 4,000만 ~ 1억 5,000만', city: '대구광역시', cate: '술집창업' }
  ],
  latestRe: [
    { id: 'R31', img: 'store/apt-room.jpg', badges: ['deal', 'new'], type: '오피스텔', trade: '전세',
      title: '만촌역 앞 풀옵션 오피스텔', price: [['전세', '1억 3,000만']],
      area: '수성구 만촌동', size: '전용 7평(23.1㎡)', floor: '8층 / 15층' },
    { id: 'R32', img: 'store/office-2.jpg', badges: ['deal', 'new'], type: '사무실', trade: '월세',
      title: '반월당역 지하 연결 4층 사무실', price: [['보증금', '1,000만'], ['월세', '75만']],
      area: '중구 덕산동', size: '전용 18평(59.5㎡)', floor: '4층 / 12층' },
    { id: 'R33', img: 'store/street-shops.jpg', badges: ['deal', 'new'], type: '상가', trade: '월세',
      title: '수성못 산책로 앞 1층 상가', price: [['보증금', '4,000만'], ['월세', '210만']],
      area: '수성구 두산동', size: '전용 16평(52.9㎡)', floor: '1층 / 4층' },
    { id: 'R34', img: 'store/apt-room-2.jpg', badges: ['deal', 'new'], type: '원룸', trade: '월세',
      title: '경북대 북문 신축 원룸', price: [['보증금', '500만'], ['월세', '45만']],
      area: '북구 산격동', size: '전용 6평(19.8㎡)', floor: '3층 / 5층' }
  ],

  /* 창업후기: 사진 · 업종 · 한 줄 요약 (12개 = 4개씩 3묶음) */
  review: [
    { id: 1, img: 'store/cafe-counter.jpg', cate: '카페', title: '오피스 상권 카페 인수 6개월, 월순수익 유지', who: '범어동 A9 인수 점주' },
    { id: 2, img: 'store/bakery.jpg', cate: '베이커리', title: '오븐 설비를 그대로 넘겨받아 첫 달부터 영업', who: '동성로 베이커리 점주' },
    { id: 3, img: 'store/restaurant-2.jpg', cate: '일반음식점', title: '점심 회전율 진단 뒤 메뉴 12개를 7개로 줄임', who: '동대구역 정식집 점주' },
    { id: 4, img: 'store/burger.jpg', cate: '패스트푸드', title: '배달 반경 진단으로 권리금 1,500만 원 낮춰 인수', who: '구미 인동 점주' },
    { id: 5, img: 'store/coffee-shop.jpg', cate: '카페', title: '대학가 방학 매출 공백을 테이크아웃으로 메움', who: '경산 카페 점주' },
    { id: 6, img: 'store/cafe-bar.jpg', cate: '술집창업', title: '주말 매출 비중을 보고 평일 영업시간 조정', who: '김광석길 포차 점주' },
    { id: 7, img: 'store/pizza.jpg', cate: '배달전문점', title: '신도시 입주 일정 맞춰 오픈, 3개월 손익분기 통과', who: '칠곡 석적 점주' },
    { id: 8, img: 'store/shop.jpg', cate: '마트&편의점', title: '유동인구 자료로 24시간 대신 18시간 영업 선택', who: '수성구 편의점 점주' },
    { id: 9, img: 'store/cafe-interior.jpg', cate: '신규창업', title: '무권리 신축 1층 자리, 창업비용 1억 1,000만 원', who: '범어역 신규 출점 점주' },
    { id: 10, img: 'store/restaurant.jpg', cate: '일반음식점', title: '양도 상담 2주 만에 인수자 연결, 공실 없이 넘김', who: '중구 양도 점주' },
    { id: 11, img: 'store/street-shops.jpg', cate: '특수상권', title: '병원 상권 약국 옆 자리, 점심 매출이 절반', who: '수성구 특수상권 점주' },
    { id: 12, img: 'store/storefront.jpg', cate: '오락&시설', title: '코인노래방 인수 전 기기 상태 점검으로 수리비 절약', who: '달서구 점주' }
  ]
};

/* ---------- 목록 · 지도 · 상세 화면용 (설계서 S-14 건수: 프랜차이즈 16 · 부동산 15) ----------
   숫자 칸(만원)은 거르기 · 정렬용. x · y 는 지도 그림 위 위치(%) */
(function (M) {
  const extra = {
    A9: { brand: '달빛커피', cateKey: 'cafe', rec: true, kind: 'fr', pNum: 12000, cNum: 18000, profitNum: 802, py: 14, cityKey: 'daegu' },
    A11: { brand: '달빛커피', cateKey: 'cafe', rec: true, kind: 'new', pNum: 0, cNum: 11000, profitNum: 0, py: 15, cityKey: 'daegu' },
    A14: { brand: '소담베이커리', cateKey: 'bakery', rec: true, kind: 'fr', pNum: 8000, cNum: 13500, profitNum: 760, py: 18, cityKey: 'daegu' },
    A17: { brand: '바로버거', cateKey: 'fast', rec: true, kind: 'fr', pNum: 5500, cNum: 9000, profitNum: 580, py: 16, cityKey: 'gumi' },
    A31: { brand: '달빛커피', cateKey: 'cafe', kind: 'fr', pNum: 4500, cNum: 7800, profitNum: 510, py: 11, cityKey: 'gyeongsan' },
    A32: { brand: '한상정식', cateKey: 'meal', kind: 'fr', pNum: 7000, cNum: 12000, profitNum: 920, py: 32, cityKey: 'daegu' },
    A33: { brand: '바삭치킨', cateKey: 'delivery', kind: 'fr', pNum: 3000, cNum: 6500, profitNum: 470, py: 12, cityKey: 'chilgok' },
    A34: { brand: '골목포차', cateKey: 'pub', kind: 'fr', pNum: 9000, cNum: 14000, profitNum: 690, py: 24, cityKey: 'daegu' }
  };
  const all = [].concat(M.frRec, M.latestFr);
  all.forEach(it => Object.assign(it, extra[it.id]));
  const fr = (id, img, badges, premium, pNum, sales, profit, profitNum, rate, title, cost, cNum, city, cityKey, cate, cateKey, brand, py) =>
    ({ id, img, badges, premium, pNum, sales, profit, profitNum, rate, title, costLbl: '인수비용', cost, cNum, city, cityKey, cate, cateKey, brand, py, kind: 'fr' });
  M.frAll = all.concat([
    fr('A35', 'store/coffee-shop.jpg', ['deal'], '1억5,000만', 15000, '5,200만', '1,040만', 1040, '20%', '동대구역 환승센터 앞 달빛커피 · 출퇴근 매출 60%', '2억 2,000만 ~ 2억 3,000만', 22000, '대구광역시', 'daegu', '카페', 'cafe', '달빛커피', 20),
    fr('A36', 'store/restaurant-2.jpg', ['deal'], '2억4,000만', 24000, '8,900만', '1,510만', 1510, '17%', '수성못 뷰 한상정식 2층 통매장 · 단체 예약 다수', '3억 4,000만 ~ 3억 6,000만', 34000, '대구광역시', 'daegu', '일반음식점', 'meal', '한상정식', 45),
    fr('A37', 'store/shop.jpg', ['deal'], '6,000만', 6000, '6,800만', '540만', 540, '8%', '달서구 아파트 단지 상가 하루24 · 담배 판매권 포함', '1억 1,000만 ~ 1억 1,500만', 11000, '대구광역시', 'daegu', '마트&편의점', 'mart', '하루24', 22),
    fr('A38', 'store/street-shops.jpg', ['talk'], '3,500만', 3500, '2,100만', '630만', 630, '30%', '계명대 앞 코인노래방 온 · 무인 운영 18부스', '8,500만 ~ 9,000만', 8500, '대구광역시', 'daegu', '오락&시설', 'leisure', '코인노래방 온', 40),
    fr('A39', 'store/bakery.jpg', ['deal'], '1억1,000만', 11000, '4,600만', '830만', 830, '18%', '범어동 학원가 소담베이커리 · 오후 간식 매출 강세', '1억 7,000만 ~ 1억 8,000만', 17000, '대구광역시', 'daegu', '베이커리', 'bakery', '소담베이커리', 17),
    fr('A40', 'store/cafe-interior.jpg', ['deal'], '5,000만', 5000, '2,400만', '470만', 470, '20%', '경북대 북문 달빛커피 · 스터디 좌석 40석', '9,500만 ~ 1억', 9500, '대구광역시', 'daegu', '카페', 'cafe', '달빛커피', 28),
    fr('A41', 'store/burger.jpg', ['deal'], '4,000만', 4000, '3,300만', '590만', 590, '18%', '구미 공단 사거리 바로버거 · 야간 배달 비중 45%', '8,000만 ~ 8,500만', 8000, '경상북도 구미시', 'gumi', '패스트푸드', 'fast', '바로버거', 15),
    fr('A42', 'store/storefront.jpg', ['deal'], '7,500만', 7500, '3,900만', '700만', 700, '18%', '대구 의료원 앞 특수상권 카페 자리', '1억 2,500만 ~ 1억 3,000만', 12500, '대구광역시', 'daegu', '특수상권', 'special', '구름분식', 13)
  ]);

  const extraRe = {
    A10: { typeKey: 'shop', gu: '수성구', dong: '범어동', dep: 3000, rent: 150, sale: 0, py: 20, floorKey: '1', years: 14, park: true, elev: true, x: 61, y: 52, rec: true },
    R21: { typeKey: 'office', gu: '수성구', dong: '범어동', dep: 2000, rent: 110, sale: 0, py: 25, floorKey: '2', years: 9, park: true, elev: true, x: 63, y: 56, rec: true },
    R22: { typeKey: 'shop', gu: '수성구', dong: '범어동', dep: 10000, rent: 480, sale: 120000, py: 300, floorKey: 'all', years: 14, park: true, elev: true, x: 59, y: 49, rec: true },
    R25: { typeKey: 'shop', gu: '수성구', dong: '두산동', dep: 5000, rent: 260, sale: 0, py: 48, floorKey: '2', years: 21, park: true, elev: false, x: 58, y: 74, rec: true },
    R31: { typeKey: 'officetel', gu: '수성구', dong: '만촌동', dep: 13000, rent: 0, sale: 0, py: 7, floorKey: 'high', years: 6, park: true, elev: true, x: 70, y: 48, res: true },
    R32: { typeKey: 'office', gu: '중구', dong: '덕산동', dep: 1000, rent: 75, sale: 0, py: 18, floorKey: 'mid', years: 18, park: false, elev: true, x: 44, y: 56 },
    R33: { typeKey: 'shop', gu: '수성구', dong: '두산동', dep: 4000, rent: 210, sale: 0, py: 16, floorKey: '1', years: 11, park: true, elev: true, x: 56, y: 77 },
    R34: { typeKey: 'oneroom', gu: '북구', dong: '산격동', dep: 500, rent: 45, sale: 0, py: 6, floorKey: 'mid', years: 2, park: false, elev: true, x: 47, y: 30, res: true }
  };
  const reBase = [].concat(M.reRec, M.latestRe);
  reBase.forEach(it => Object.assign(it, extraRe[it.id]));
  const re = (id, img, badges, type, typeKey, trade, title, price, gu, dong, size, floor, o) =>
    Object.assign({ id, img, badges, type, typeKey, trade, title, price, area: gu + ' ' + dong, gu, dong, size, floor }, o);
  M.reAll = reBase.concat([
    re('R41', 'store/shop.jpg', ['deal'], '상가', 'shop', '월세', '만촌동 아파트 정문 1층 상가', [['보증금', '3,000만'], ['월세', '170만']], '수성구', '만촌동', '전용 17평(56.2㎡)', '1층 / 3층', { dep: 3000, rent: 170, py: 17, floorKey: '1', years: 16, park: true, elev: false, x: 72, y: 53 }),
    re('R42', 'store/office.jpg', ['deal'], '사무실', 'office', '월세', '만촌역 4번 출구 3층 사무실', [['보증금', '1,500만'], ['월세', '90만']], '수성구', '만촌동', '전용 22평(72.7㎡)', '3층 / 7층', { dep: 1500, rent: 90, py: 22, floorKey: 'mid', years: 12, park: true, elev: true, x: 68, y: 45 }),
    re('R50', 'store/storefront.jpg', ['deal'], '상가', 'shop', '월세', '황금동 대로변 1층 상가', [['보증금', '3,500만'], ['월세', '180만']], '수성구', '황금동', '전용 18평(59.5㎡)', '1층 / 5층', { dep: 3500, rent: 180, py: 18, floorKey: '1', years: 10, park: true, elev: true, x: 63, y: 69 }),
    re('R43', 'store/building.jpg', ['deal'], '상가건물', 'shop', '매매', '상인역 도보 2분 4층 상가건물 통매매', [['매매가', '8억 5,000만']], '달서구', '상인동', '대지 62평 · 연면적 210평', '지상 4층', { yield: '연 4.9%', dep: 0, rent: 0, sale: 85000, py: 210, floorKey: 'all', years: 19, park: true, elev: true, x: 24, y: 82 }),
    re('R44', 'store/apartment.jpg', ['deal'], '아파트', 'apt', '전세', '월성동 대단지 84㎡ 남향 아파트', [['전세', '3억 2,000만']], '달서구', '월성동', '전용 25평(84.9㎡)', '12층 / 25층', { dep: 32000, rent: 0, py: 25, floorKey: 'high', years: 22, park: true, elev: true, x: 20, y: 74, res: true }),
    re('R45', 'store/street-shops.jpg', ['talk'], '상가', 'shop', '월세', '상인동 먹자골목 1층 코너 상가', [['보증금', '2,000만'], ['월세', '130만']], '달서구', '상인동', '전용 19평(62.8㎡)', '1층 / 2층', { dep: 2000, rent: 130, py: 19, floorKey: '1', years: 27, park: false, elev: false, x: 27, y: 79 }),
    re('R46', 'store/apt-room-2.jpg', ['deal'], '빌라', 'villa', '월세', '송현동 신축 투룸 빌라', [['보증금', '1,000만'], ['월세', '55만']], '달서구', '송현동', '전용 13평(43.0㎡)', '4층 / 5층', { dep: 1000, rent: 55, py: 13, floorKey: 'high', years: 1, park: true, elev: true, x: 31, y: 70, res: true }),
    re('R47', 'store/cafe-bar.jpg', ['deal'], '상가', 'shop', '월세', '삼덕동 김광석길 2층 상가', [['보증금', '2,500만'], ['월세', '120만']], '중구', '삼덕동', '전용 21평(69.4㎡)', '2층 / 3층', { dep: 2500, rent: 120, py: 21, floorKey: '2', years: 33, park: false, elev: false, x: 47, y: 53 }),
    re('R48', 'store/office-2.jpg', ['deal'], '사무실', 'office', '월세', '구미역 앞 업무빌딩 5층 사무실', [['보증금', '1,000만'], ['월세', '60만']], '구미시', '원평동', '전용 30평(99.2㎡)', '5층 / 9층', { dep: 1000, rent: 60, py: 30, floorKey: 'mid', years: 24, park: true, elev: true, far: 'gumi' }),
    re('R49', 'store/apt-room.jpg', ['deal'], '원룸', 'oneroom', '월세', '영남대 정문 풀옵션 원룸', [['보증금', '300만'], ['월세', '38만']], '경산시', '대동', '전용 6평(19.8㎡)', '2층 / 4층', { dep: 300, rent: 38, py: 6, floorKey: '2', years: 8, park: false, elev: false, res: true, far: 'gyeongsan' })
  ]);

  /* 브랜드 원형 고르기 순서 (관리자 표시 순서) */
  M.brands = ['달빛커피', '소담베이커리', '바로버거', '한상정식', '골목포차', '하루24', '바삭치킨', '코인노래방 온', '구름분식', '오늘국수', '메밀정원', '새벽마트'];

  /* 지역 (시 · 도 > 시 · 군 · 구 > 동) */
  M.region = {
    '대구광역시': { '수성구': ['범어동', '만촌동', '수성동', '황금동', '두산동'], '중구': ['삼덕동', '덕산동', '동성로'], '달서구': ['상인동', '월성동', '송현동'], '북구': ['산격동', '복현동'], '동구': ['신암동', '효목동'] },
    '경상북도': { '구미시': ['원평동', '인동동'], '경산시': ['대동', '중방동'], '칠곡군': ['석적읍', '왜관읍'], '경주시': ['황오동', '동천동'], '포항시': ['양덕동', '장성동'] }
  };
  /* 대구 시내 지도 위 동 위치 (지도 그림 기준 %) */
  M.dongPos = { 범어동: [61, 53], 만촌동: [70, 49], 수성동: [55, 63], 황금동: [63, 69], 두산동: [57, 75], 삼덕동: [47, 53], 덕산동: [44, 56], 동성로: [44, 51], 상인동: [25, 80], 월성동: [20, 73], 송현동: [31, 70], 산격동: [47, 30], 복현동: [53, 28], 신암동: [60, 38], 효목동: [72, 40] };

  /* 매물 상세(S-05) — 설계서 시연 전환 3가지 */
  M.detail = {
    fr: { id: 'A9', views: 128, checked: '2026. 11. 9.', status: 'talk', urgent: true, tags: ['오피스 상권', '1층'],
      title: '범어동 오피스 상권 테이크아웃 커피', cls: ['프랜차이즈', '카페', '달빛커피', '양도', '대구광역시'],
      photos: ['store/cafe-counter.jpg', 'store/cafe-interior.jpg', 'store/coffee-shop.jpg', 'store/cafe-bar.jpg', 'store/bakery.jpg'], photoTotal: 10,
      key: [['권리금', '1억 2,000만'], ['인수비용', '1억 8,000만 ~ 1억 9,000만'], ['월 평균매출', '3,600만'], ['월순수익', '802만', '순수익률 22%'], ['월 투자수익률', '4.5%', '최소 인수비용 기준'], ['권리금 회수기간', '1년 3개월']],
      basis: '기준 최근 12개월(2025. 10. ~ 2026. 9.) 월평균 · 출처 POS 자료',
      bar: { name: '인수비용', total: '1억 8,000만 ~ 1억 9,000만', parts: [['권리금', 12000, '1억 2,000만'], ['기존 보증금', 5000, '5,000만'], ['가맹 · 교육 · 양도 수수료', 1000, '1,000만']], note: '리뉴얼(본사 요구 시) 0 ~ 1,000만' },
      take: [['인수 가능일', '즉시'], ['권리금 회수기간', '1년 3개월']],
      profit: { sales: '3,600만', stats: [['마진율', '65%'], ['매출이익', '2,340만', '월매출 − 재료비'], ['경비합계', '1,538만', '재료비 제외'], ['손익분기점', '월 2,366만']],
        rows: [['재료비', '1,260만', 35], ['인건비', '800만', 22], ['월세', '385만', 11], ['관리비', '23만', 1], ['기타경비', '330만', 9], ['월수익', '802만', 22]] },
      info: [['기존 보증금', '5,000만'], ['기존 월세(임차료)', '월 385만'], ['권리금 및 시설비용', '1억 2,000만'], ['전용 면적', '14평(46.3㎡)'], ['관리비', '월 23만'], ['층수', '1층 / 5층'], ['주차대수', '10대'], ['방향', '남향'], ['업종', '카페'], ['인수비용', '1억 8,000만 ~ 1억 9,000만'], ['운영방식', '반오토'], ['점주 투입 시간', '하루 4시간'], ['소재지', '대구광역시'], ['월 평균매출', '3,600만'], ['연간 평균매출', '4억 1,800만'], ['월순수익 · 순수익률', '802만 · 22%'], ['연간 순수익', '9,500만'], ['매출 기준 · 출처', '최근 12개월 월평균 · POS 자료'], ['매물 구분', '양도 매물']],
      facts: [['bx-layer', '해당 층', '1층 / 지상 5층'], ['bx-area', '전용 면적', '14평(46.3㎡)'], ['bx-droplet', '화장실', '있음'], ['bx-chevrons-up', '엘리베이터', '있음'], ['bx-car', '주차', '매장 전용 없음 · 건물 10대']],
      feats: ['즉시 영업 가능', '레시피 전수', '1인 운영'], desc: '오피스 밀집 지역 1층 코너 매장입니다.',
      agent: { name: '홍길동 팀장', role: '프랜차이즈 담당', tel: '010-0000-0000' } },
    new: { id: 'A11', views: 54, checked: '2026. 11. 9.', status: 'deal', fresh: true, tags: ['신축 1층', '역세권'],
      title: '범어역 신축 1층 · 달빛커피 신규 출점 자리', cls: ['프랜차이즈', '카페', '달빛커피', '신규 창업', '월세', '대구광역시'],
      photos: ['store/cafe-interior.jpg', 'store/coffee-shop.jpg', 'store/cafe-counter.jpg', 'store/storefront.jpg'], photoTotal: 6,
      key: [['창업비용', '1억 1,000만 ~ 1억 2,500만'], ['바닥권리금 (자리값)', '없음 (무권리)'], ['보증금 / 월세', '3,000만 / 180만', '', true], ['예상 월매출', '2,800만', '추정'], ['전용면적', '15평(49.6㎡)'], ['입점 가능일', '2027. 1. 이후']],
      basis: '예상 월매출은 가맹본부가 제시한 추정치이며 실제 영업 실적이 아닙니다.',
      bar: { name: '창업비용', total: '1억 1,000만 ~ 1억 2,500만', parts: [['보증금', 3000, '3,000만'], ['가맹 · 교육비', 1500, '1,500만'], ['인테리어 · 장비', 6500, '6,500만 ~ 8,000만']], note: '바닥권리금 없음 (무권리)' },
      info: [['보증금', '3,000만'], ['월세', '월 180만'], ['바닥권리금 (자리값)', '없음 (무권리)'], ['관리비', '월 20만'], ['전용 면적', '15평(49.6㎡)'], ['층수', '1층 / 6층'], ['주차대수', '12대'], ['방향', '남향'], ['업종 · 브랜드', '카페 · 달빛커피'], ['창업 비용', '1억 1,000만 ~ 1억 2,500만'], ['운영방식', '반오토 (본사 권장)'], ['소재지', '대구광역시'], ['예상 월매출', '2,800만 (본사 제시 · 추정)'], ['매물 구분', '신규 창업']],
      facts: [['bx-layer', '해당 층', '1층 / 지상 6층'], ['bx-area', '전용 면적', '15평(49.6㎡)'], ['bx-droplet', '화장실', '있음'], ['bx-chevrons-up', '엘리베이터', '있음'], ['bx-car', '주차', '건물 공용 12대']],
      feats: ['신축 1층 · 무권리', '범어역 도보 2분', '본사 상권 분석 완료'], desc: '신축 오피스 빌딩 1층, 달빛커피 본사가 추천하는 신규 출점 자리입니다.',
      agent: { name: '홍길동 팀장', role: '프랜차이즈 담당', tel: '010-0000-0000' } },
    re: { id: 'A10', views: 96, checked: '2026. 11. 9.', status: 'deal', urgent: true, tags: ['대로변', '코너', '1층'],
      title: '범어네거리 대로변 1층 코너 상가', cls: ['부동산', '상가', '월세', '수성구 범어동'],
      photos: ['store/storefront.jpg', 'store/shop.jpg', 'store/street-shops.jpg', 'store/building.jpg'], photoTotal: 8,
      key: [['거래유형', '월세'], ['보증금 / 월세', '3,000만 / 150만', '', true], ['관리비', '15만'], ['월 고정비', '165만'], ['권리금', '협의'], ['전용면적', '20평(66.1㎡)']],
      cost: { dep: '3,000만', fixed: '165만', vat: '부가세 포함 약 181.5만', parts: [['월세', '150만', 91], ['관리비', '15만', 9]], year: '1,980만' },
      info: [['보증금', '3,000만'], ['월세', '150만'], ['관리비', '15만'], ['권리금', '협의'], ['해당층 / 총층수', '1층 / 6층'], ['전용면적', '20평(66.1㎡)'], ['용도지구', '일반상업지역'], ['주차대수', '12대'], ['방향', '남향'], ['입주 가능일', '즉시 입주'], ['대지 평수', '85평'], ['추천 업종', '카페 · 베이커리 · 편의점'], ['소재지', '대구광역시 수성구 범어동'], ['엘리베이터', '있음']],
      facts: [['bx-layer', '해당 층', '1층 / 지상 6층'], ['bx-area', '전용 / 공급', '20평(66.1㎡) / 30평(99.2㎡)'], ['bx-droplet', '화장실', '내부 1개'], ['bx-chevrons-up', '엘리베이터', '있음'], ['bx-car', '주차', '가능 · 12대'], ['bx-calendar', '입주 가능일', '즉시 입주']],
      building: [['건축물용도', '제2종 근린생활시설'], ['상가명', '범어 OO빌딩'], ['상가종류', '근린상가'], ['건물 층수', '지상 6층'], ['사용승인일', '2012. 6. 18.'], ['주차대수', '12대']],
      feats: ['대로변 코너 · 두 면 노출', '즉시 입주', '업종 협의 가능'], desc: '범어네거리 대로변 1층 코너 상가입니다.',
      place: '대구광역시 수성구 범어동', dong: '범어동',
      agent: { name: '홍길동 팀장', role: '중개사무소 담당', tel: '010-0000-0000' } }
  };

  /* 창업후기 · 전문가 진단 (S-09) */
  M.review.forEach(r => { r.type = 'review'; r.sum = r.title; });
  M.review[0].title = '범어동 오피스 상권 카페 인수 후기';
  M.review[0].sum = '인수 6개월, 월순수익 800만 유지';
  M.reports = [
    { id: 101, type: 'report', img: 'store/street-shops.jpg', cate: '카페', title: '수성구 카페 상권 리포트', sum: '범어 · 만촌 · 수성동 카페 128곳의 평일 · 주말 매출 흐름' },
    { id: 102, type: 'report', img: 'store/office.jpg', cate: '특수상권', title: '동대구역 오피스 상권 점심 수요 리포트', sum: '반경 500m 직장인 2만 1천 명, 점심 객단가 1만 1천 원' },
    { id: 103, type: 'report', img: 'store/restaurant.jpg', cate: '일반음식점', title: '달서구 상인동 먹자골목 저녁 상권 리포트', sum: '저녁 매출 비중 64%, 금 · 토요일 쏠림' },
    { id: 104, type: 'report', img: 'store/shop.jpg', cate: '마트&편의점', title: '대단지 아파트 상가 편의점 입지 리포트', sum: '1,500세대 이상 단지 정문 상가의 객수 비교' }
  ];

  /* 자주 묻는 질문 (S-12): 분야 프랜차이즈 · 부동산 × 주제 4종 */
  M.faq = [
    { area: 'fr', topic: 'reg', q: '매물 등록에 비용이 드나요?', a: '등록 접수는 무료입니다.' },
    { area: 'fr', topic: 'reg', q: '프랜차이즈 매물은 위치가 어디까지 공개되나요?', a: '시 단위(예: 대구광역시)까지만 공개됩니다. 정확한 위치는 상담 후 안내드립니다.' },
    { area: 'fr', topic: 'deal', q: '양도 매물을 인수하려면 어떤 순서로 진행되나요?', a: '상담 신청 → 담당자 연락 → 매장 확인 → 가맹본부 양도 승인 → 계약 순서로 진행됩니다.' },
    { area: 'fr', topic: 'cost', q: '인수비용에는 무엇이 들어가나요?', a: '권리금, 기존 보증금, 가맹 · 교육비와 양도 수수료가 들어갑니다. 본사가 리뉴얼을 요구하면 그 비용이 더해집니다.' },
    { area: 'fr', topic: 'talk', q: '상권 진단은 어떻게 받나요?', a: '상담문의에서 「상권 진단 신청」을 고르고 연락처를 남기시면 담당자가 연락드립니다.' },
    { area: 're', topic: 'reg', q: '부동산 매물은 언제 공개되나요?', a: '담당자가 내용을 확인 · 승인한 뒤 목록과 지도에 공개합니다.' },
    { area: 're', topic: 'deal', q: '권리금 협의로 등록하면 어떻게 보이나요?', a: '고객 화면에는 「협의」로만 보이고, 적은 금액은 담당자만 확인합니다.' },
    { area: 're', topic: 'cost', q: '중개 수수료는 얼마인가요?', a: '법정 중개보수 요율 안에서 계약 전에 안내드립니다.' },
    { area: 're', topic: 'talk', q: '원하는 조건의 매물이 없으면 어떻게 하나요?', a: '상담문의에서 「양수 희망」으로 조건을 남기시면 맞는 매물이 나올 때 연락드립니다.' }
  ];
})(window.MOCK);

/* 설계서 S-14 건수에 맞춤: 부동산 15건 (수성구 7 · 달서구 4 · 중구 2 · 구미시 1 · 경산시 1) */
window.MOCK.reAll = window.MOCK.reAll.filter(r => ['R41', 'R42', 'R34'].indexOf(r.id) < 0);

/* 설계서 S-09 예시: 첫 후기의 고민 → 진단 → 결과 */
window.MOCK.review[0].story = [['고민 · 인수 전', '권리금 대비 수익이 맞는지 걱정'], ['진단 · 상권닥터', '주변 오피스 유동인구와 매출 자료 확인'], ['결과 · 인수 후', '인수 6개월, 월순수익 800만 유지']];
