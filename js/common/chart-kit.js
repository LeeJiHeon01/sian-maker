/* 공통 차트 도구 Kit.chart : Chart.js 4 위에 시안 토큰(색 · 글꼴 · 선 · 모서리) · 접근성(그림 설명 + 같은 값의 숨김 표) · 움직임 줄이기를 입힌다.
 * 차트가 있는 화면에서만 Chart.js(CDN) 다음, kit.js 다음에 불러온다 (SKILL 4-5 · 6-3).
 * 쓰는 법: Kit.chart(담을요소, { type: 'bar' | 'hbar' | 'line' | 'doughnut', title, labels, series: [{ name, data, color }], unit, stacked, zero, center: { text, sub } })
 */
(function () {
	'use strict';
	if (!window.Kit) return;
	var root = document.documentElement;

	function tok(name, el) { return getComputedStyle(el || root).getPropertyValue(name).trim(); }
	function num(v, d) { var n = parseFloat(v); return isNaN(n) ? d : n; }
	/* 색 차례 : 시안 layout.css 의 --chart_1 ~ --chart_6, 없으면 대표색 · 보조색 · 제목색 · 선 색 */
	function palette(el) {
		var list = [];
		for (var i = 1; i <= 6; i++) { var c = tok('--chart_' + i, el); if (c) list.push(c); }
		if (!list.length) list = [tok('--main_color', el), tok('--sub_color', el), tok('--tit_color', el), tok('--line_form', el)].filter(Boolean);
		return list;
	}
	function alpha(c, a) {
		var m = /^#([0-9a-f]{6})$/i.exec(c);
		if (!m) return c;
		var n = parseInt(m[1], 16);
		return 'rgba(' + (n >> 16) + ', ' + ((n >> 8) & 255) + ', ' + (n & 255) + ', ' + a + ')';
	}
	function fmt(v, unit) { return Number(v).toLocaleString('ko-KR') + (unit || ''); }

	/* 같은 값을 담은 표 : 화면낭독기 · 차트를 못 그릴 때 대신 보여 줌 */
	function table(o, visible) {
		var head = '<tr><th scope="col">구분</th>' + o.series.map(function (s) { return '<th scope="col">' + Kit.esc(s.name) + '</th>'; }).join('') + '</tr>';
		var body = o.labels.map(function (l, i) {
			return '<tr><th scope="row">' + Kit.esc(l) + '</th>' + o.series.map(function (s) { return '<td>' + Kit.esc(fmt(s.data[i], o.unit)) + '</td>'; }).join('') + '</tr>';
		}).join('');
		return '<table class="' + (visible ? 'chart_table' : 'sr_only') + '"><caption>' + Kit.esc(o.title) + (o.unit ? ' (단위: ' + Kit.esc(o.unit.trim()) + ')' : '') + '</caption><thead>' + head + '</thead><tbody>' + body + '</tbody></table>';
	}

	/* 도넛 가운데 합계 */
	var centerText = {
		id: 'kitCenter',
		afterDraw: function (c, args, opt) {
			if (!opt || !opt.text) return;
			var a = c.chartArea, x = (a.left + a.right) / 2, y = (a.top + a.bottom) / 2, ctx = c.ctx;
			ctx.save();
			ctx.textAlign = 'center';
			ctx.textBaseline = 'middle';
			ctx.fillStyle = opt.color;
			ctx.font = '800 ' + opt.size + 'px ' + opt.font;
			ctx.fillText(opt.text, x, y - (opt.sub ? opt.size * 0.35 : 0));
			if (opt.sub) {
				ctx.fillStyle = opt.subColor;
				ctx.font = '500 ' + Math.round(opt.size * 0.42) + 'px ' + opt.subFont;
				ctx.fillText(opt.sub, x, y + opt.size * 0.55);
			}
			ctx.restore();
		}
	};

	function chart(host, o) {
		if (!host || !o) return null;
		var type = o.type || 'bar', isDonut = type === 'doughnut', isH = type === 'hbar';
		if (typeof window.Chart !== 'function') {
			host.innerHTML = table(o, true);
			return null;
		}
		host.innerHTML = '<div class="chart_canvas"><canvas role="img" aria-label="' + Kit.esc(o.title + ' 그래프. 같은 값을 이어지는 표로도 제공합니다.') + '"></canvas></div>' + table(o, false);
		var box = host.querySelector('.chart_canvas'), canvas = box.querySelector('canvas');
		var pal = palette(host), txt = tok('--txt_mute', host) || '#666', grid = tok('--line_soft', host) || '#eee';
		var font = tok('--txt_font', host) || 'sans-serif', titFont = tok('--tit_font', host) || font;
		var radius = num(tok('--radius_sm', host), 4), reduce = window.App && App.reduceMotion && App.reduceMotion.matches;

		var datasets = o.series.map(function (s, i) {
			var c = s.color || pal[i % pal.length], d = { label: s.name, data: s.data };
			if (isDonut) {
				d.backgroundColor = o.labels.map(function (l, k) { return (s.colors && s.colors[k]) || pal[k % pal.length]; });
				d.borderColor = tok('--bg_color', host) || '#fff';
				d.borderWidth = 2;
				d.hoverOffset = 6;
			} else if (type === 'line') {
				d.borderColor = c;
				d.backgroundColor = o.series.length === 1 ? alpha(c, 0.12) : c;
				d.fill = o.series.length === 1;
				d.tension = 0.3;
				d.borderWidth = 2;
				d.pointRadius = 3;
				d.pointHoverRadius = 6;
				d.pointBackgroundColor = tok('--bg_color', host) || '#fff';
			} else {
				d.backgroundColor = c;
				d.borderRadius = radius;
				d.maxBarThickness = 40;
			}
			return d;
		});

		var scale = function (axis) {
			return {
				stacked: !!o.stacked,
				beginAtZero: o.zero != null ? o.zero : type !== 'line',
				grid: { color: grid, display: axis === (isH ? 'x' : 'y'), drawTicks: false },
				border: { display: false },
				ticks: { color: txt, padding: 8, callback: function (v) { var vv = this.getLabelForValue ? this.getLabelForValue(v) : v; return axis === (isH ? 'x' : 'y') ? fmt(v, o.unit) : vv; } }
			};
		};

		var cfg = {
			type: isH ? 'bar' : type,
			data: { labels: o.labels, datasets: datasets },
			options: {
				responsive: true,
				maintainAspectRatio: box.clientHeight === 0,
				aspectRatio: isDonut ? 1.6 : 2,
				indexAxis: isH ? 'y' : 'x',
				animation: reduce ? false : { duration: window.App ? App.token('--dur_slow') * 2 : 600 },
				interaction: { mode: isDonut ? 'nearest' : 'index', intersect: isDonut },
				cutout: isDonut ? '68%' : undefined,
				layout: { padding: 4 },
				plugins: {
					legend: {
						display: isDonut || o.series.length > 1,
						position: isDonut ? 'right' : 'bottom',
						labels: { color: tok('--txt_color', host) || txt, usePointStyle: true, pointStyle: 'circle', boxWidth: 8, boxHeight: 8, padding: 16 }
					},
					tooltip: {
						backgroundColor: tok('--tit_color', host) || '#111',
						titleColor: tok('--txt_inv', host) || '#fff',
						bodyColor: tok('--txt_inv', host) || '#fff',
						padding: 12,
						cornerRadius: radius,
						boxPadding: 4,
						callbacks: {
							label: function (c) {
								var v = isDonut ? c.parsed : (isH ? c.parsed.x : c.parsed.y);
								return ' ' + (isDonut ? c.label : c.dataset.label) + ' ' + fmt(v, o.unit);
							}
						}
					},
					kitCenter: isDonut && o.center ? {
						text: o.center.text, sub: o.center.sub, size: o.center.size || 28,
						color: tok('--tit_color', host) || '#111', subColor: txt, font: titFont, subFont: font
					} : false
				},
				scales: isDonut ? {} : { x: scale('x'), y: scale('y') }
			},
			plugins: [centerText]
		};
		Chart.defaults.font.family = font;
		Chart.defaults.font.size = 13;
		Chart.defaults.color = txt;
		return new Chart(canvas, cfg);
	}

	Kit.chart = chart;
	Kit.chartColors = palette;
})();
