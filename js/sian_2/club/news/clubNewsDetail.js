/* 활동 소식 보기 */
document.addEventListener('DOMContentLoaded', function () {
	UI.detailPage({
		items: MOCK.clubNews, detail: 'clubNewsDetail', list: 'clubNewsList',
		render: function (n) { return UI.viewHead(n.club, '', n.tit, [['등록일', n.date], ['조회', n.view]]) + '<div class="bbsView_body"><div class="bbsView_contents">' + UI.paras(n.body) + '</div></div>'; }
	});
});
