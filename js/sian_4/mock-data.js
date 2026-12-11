/* 시안 4 가상 데이터 : 사업영역 · 경쟁력 숫자 · 주요 프로젝트 · 고객사. 회사 · 고객사 · 수치는 모두 가상 */
window.MOCK = {
	biz: [
		{ key: 'factory', no: '01', name: '스마트팩토리 구축', en: 'SMART FACTORY', photo: 'sian_4/biz-smart-factory.jpg',
			exp: '라인 레이아웃 설계부터 MES · 설비 연동까지 생산 현장을 한 번에 디지털로 옮깁니다.',
			tags: ['MES 구축', '설비 연동', '라인 레이아웃'] },
		{ key: 'vision', no: '02', name: 'AI 품질검사', en: 'AI INSPECTION', photo: 'sian_4/biz-ai-vision.jpg',
			exp: '비전 카메라와 딥러닝 판정 모델로 외관 · 치수 불량을 라인 속도 그대로 걸러 냅니다.',
			tags: ['외관 검사', '치수 측정', '불량 이력'] },
		{ key: 'robot', no: '03', name: '산업용 로봇 자동화', en: 'ROBOT AUTOMATION', photo: 'sian_4/biz-robot.jpg',
			exp: '용접 · 이송 · 적재 로봇 셀을 설계하고, 기존 설비와 안전 기준에 맞춰 붙입니다.',
			tags: ['용접 셀', '이송 · 적재', '안전 인증'] },
		{ key: 'data', no: '04', name: '데이터 분석', en: 'DATA ANALYTICS', photo: 'sian_4/biz-data.jpg',
			exp: '설비 가동률과 불량 원인을 대시보드로 보여 주고, 다음 정비 시점을 미리 알립니다.',
			tags: ['가동률 분석', '불량 원인', '예지 정비'] }
	],
	power: [
		{ num: '312', unit: '개 라인', tit: '9개 업종 생산 라인 구축',
			exp: '자동차 부품 · 2차전지 · 반도체 · 식품 등 업종별 라인을 직접 설계하고 시운전까지 맡았습니다.',
			basis: '2014년 창업 후 누적 · 2025년 12월 기준' },
		{ num: '99.4', unit: '%', tit: 'AI 품질검사 불량 검출률',
			exp: '같은 라인에서 사람이 눈으로 검사할 때보다 놓치는 불량이 줄었습니다.',
			basis: '도입 고객사 48곳 평균', bar: [['육안 검사', 92.1], ['AI 검사', 99.4]] },
		{ num: '27', unit: '%', tit: '구축 뒤 시간당 생산량 증가',
			exp: '라인 병목을 디지털 트윈으로 먼저 찾아 고친 뒤 설비를 놓기 때문에 시운전 기간도 짧습니다.',
			basis: '구축 12개월 뒤 평균 · 2023~2025년 준공 라인', bar: [['구축 전', 100], ['구축 후', 127]] },
		{ num: '4', unit: '시간', tit: '장애 접수 뒤 현장 도착',
			exp: '판교 본사와 전국 6개 서비스 거점의 엔지니어가 24시간 교대로 대기합니다.',
			basis: '2025년 평균 도착 3.2시간' }
	],
	projects: [
		{ id: 'p2', biz: '스마트팩토리 구축', field: '물류', client: '세온로지스', tit: '물류센터 원형 분류 컨베이어 자동화',
			period: '2024.08 ~ 2025.04', metric: ['시간당 처리', '14,000박스'], photo: 'sian_4/pj-sorter.jpg' },
		{ id: 'p1', biz: '산업용 로봇 자동화', field: '자동차 부품', client: '한빛오토텍', tit: '차체 용접 라인 로봇 셀 12기 구축',
			period: '2025.03 ~ 2025.11', metric: ['사이클 타임', '−22%'], photo: 'sian_4/pj-auto-body.jpg' },
		{ id: 'p3', biz: '데이터 분석', field: '반도체', client: '누리세미', tit: '반도체 장비 공정 데이터 수집 · 분석',
			period: '2024.11 ~ 2025.06', metric: ['설비 가동률', '+11%p'], photo: 'sian_4/pj-cleanroom.jpg' },
		{ id: 'p4', biz: '스마트팩토리 구축', field: '2차전지', client: '다솜에너지', tit: '2차전지 공장 AGV 자재 이송 체계',
			period: '2025.01 ~ 2025.09', metric: ['이송 인력', '−60%'], photo: 'sian_4/pj-agv-logistics.jpg' }
	],
	clients: [
		['hanbit_autotech', '한빛오토텍'], ['seon_logis', '세온로지스'], ['nuri_semi', '누리세미'], ['dasom_energy', '다솜에너지'],
		['goeun_food', '고은푸드'], ['taesung_steel', '태성철강'], ['haeram_pack', '해람패키징'], ['ilsin_precision', '일신정밀'],
		['bomi_bio', '보미바이오팜'], ['daehan_mold', '대한금형'], ['sora_display', '소라디스플레이'], ['yeon_chem', '연우케미칼']
	],
	interests: ['스마트팩토리 구축', 'AI 품질검사', '산업용 로봇 자동화', '데이터 분석', '아직 정하지 못함']
};
