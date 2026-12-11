/* 시안 2 재사용 조각 window.UI : 주소 표 · 목록 + 쪽 번호 · 검색 · 칩 · 폼 검사 · 약관 · 확인 창 · 단계 · 첨부 · 아코디언 · 비밀번호 · 목록 한 줄 그리기 */
(function () {
	'use strict';
	var e = Kit.esc, ic = Kit.icon;

	/* ---------- 주소 표 ---------- */
	var ROUTES = {
		main: '', ui: '',
		greeting: 'about/greeting', history: 'about/history', facility: 'about/facility', location: 'about/location',
		regularList: 'course/regular', regularDetail: 'course/regular', regularForm: 'course/regular',
		onedayList: 'course/oneday', onlineList: 'course/online', guide: 'course/guide',
		space: 'space/space', rentalForm: 'space/rental', rentalStatus: 'space/status',
		clubList: 'club/club', clubDetail: 'club/club', clubForm: 'club/register',
		clubNewsList: 'club/news', clubNewsDetail: 'club/news',
		noticeList: 'community/notice', noticeDetail: 'community/notice',
		archiveList: 'community/archive', archiveDetail: 'community/archive',
		faq: 'community/faq', qnaList: 'community/qna', qnaDetail: 'community/qna', qnaForm: 'community/qna',
		myCourse: 'mypage/course', myRental: 'mypage/rental', myInfo: 'mypage/info',
		login: 'member/login', join: 'member/join', find: 'member/find',
		search: 'help/search', sitemap: 'help/sitemap', policy: 'help/policy', terms: 'help/terms'
	};
	function url(name, q) {
		var ctx = document.body.getAttribute('data-ctx') || '';
		var dir = ROUTES[name];
		var file = name === 'main' ? 'index' : name;
		var u = ctx + '/jsp/sian_2/' + (dir ? dir + '/' : '') + file + '.jsp';
		if (q) {
			var s = new URLSearchParams();
			Object.keys(q).forEach(function (k) { if (q[k] !== '' && q[k] != null) s.set(k, q[k]); });
			var t = s.toString();
			if (t) u += '?' + t;
		}
		return u;
	}

	/* ---------- 가상 회원 ---------- */
	var USER_KEY = 'sian2_user';
	function user() { return App.store.get(USER_KEY, null); }
	function login(id) { App.store.set(USER_KEY, { id: id || 'learner01', name: MOCK.user.name }); }
	function logout() { App.store.set(USER_KEY, null); }
	function needLogin() {
		if (user()) return true;
		App.store.set('sian2_after_login', location.pathname + location.search);
		location.href = url('login');
		return false;
	}

	/* ---------- 글자 ---------- */
	function hasBatchim(w) {
		var c = String(w).trim().slice(-1).charCodeAt(0);
		if (c >= 0xAC00 && c <= 0xD7A3) return (c - 0xAC00) % 28 !== 0;
		return /[013678lmnr]$/i.test(String(w).trim());
	}
	function josa(w, pair) { var p = pair.split('/'); return w + (hasBatchim(w) ? p[0] : p[1]); }
	function mark(text, q) {
		var t = e(text);
		if (!q) return t;
		var safe = e(q).replace(/[.*+?^${}()|[\]\\]/g, '\\$&');
		return t.replace(new RegExp('(' + safe + ')', 'gi'), '<mark>$1</mark>');
	}
	function won(n) { return Number(n).toLocaleString('ko-KR') + '원'; }

	/* ---------- 서브 틀 : 인쇄 · 주소 복사 ---------- */
	function initSub() {
		document.addEventListener('click', function (ev) {
			if (ev.target.closest('[data-print]')) { window.print(); return; }
			var c = ev.target.closest('[data-copy-url]');
			if (!c) return;
			var text = c.getAttribute('data-copy-url') || location.href;
			var done = function () { App.toast(c.getAttribute('data-copy-msg') || '주소를 복사했습니다.'); };
			if (navigator.clipboard) navigator.clipboard.writeText(text).then(done, done); else done();
		});
		document.addEventListener('click', function (ev) {
			var o = ev.target.closest('[data-logout]');
			if (o) { ev.preventDefault(); logout(); App.toast('로그아웃했습니다.'); setTimeout(function () { location.href = url('main'); }, 600); }
		});
		var u = user();
		App.qa('[data-login-link]').forEach(function (a) {
			if (!u) return;
			a.textContent = '로그아웃';
			a.setAttribute('href', '#');
			a.setAttribute('data-logout', '');
		});
		App.qa('[data-join-link]').forEach(function (a) {
			if (!u) return;
			a.textContent = '마이페이지';
			a.setAttribute('href', url('myCourse'));
		});
	}

	/* ---------- 목록 + 쪽 번호 ---------- */
	function pagerHtml(cur, total) {
		if (total <= 1) return '';
		var h = '<button type="button" class="page_control" data-go="' + (cur - 1) + '"' + (cur === 1 ? ' disabled' : '') + ' aria-label="이전 쪽">' + ic('chevron-left') + '</button>';
		var start = Math.max(1, Math.min(cur - 2, total - 4)), end = Math.min(total, start + 4);
		for (var i = start; i <= end; i++) {
			h += '<button type="button" class="num_btn" data-go="' + i + '"' + (i === cur ? ' aria-current="page"' : '') + ' aria-label="' + i + '쪽">' + i + '</button>';
		}
		h += '<button type="button" class="page_control" data-go="' + (cur + 1) + '"' + (cur === total ? ' disabled' : '') + ' aria-label="다음 쪽">' + ic('chevron-right') + '</button>';
		return h;
	}
	function skel(n, rowTag) {
		var row = '<span class="skel_line"></span><span class="skel_line"></span><span class="skel_line"></span>';
		var out = '';
		for (var i = 0; i < n; i++) out += rowTag === 'tr' ? '' : '<li class="skel_row" aria-hidden="true">' + row + '</li>';
		return out;
	}
	function initList(o) {
		var state = { items: o.items || [], page: 1, first: true };
		var per = o.per || 8;
		var isTable = o.list.tagName === 'TBODY';
		var cols = o.cols || 5;
		function wrapMsg(html) {
			return isTable ? '<tr><td colspan="' + cols + '">' + html + '</td></tr>' : '<li>' + html + '</li>';
		}
		function paint() {
			var forced = Kit.forcedState();
			var total = Math.max(1, Math.ceil(state.items.length / per));
			if (state.page > total) state.page = total;
			if (o.count) o.count.textContent = forced === 'empty' || forced === 'error' ? 0 : state.items.length;
			if (forced === 'error') {
				o.list.innerHTML = wrapMsg(Kit.stateMessage(true, '목록을 불러오지 못했습니다. 잠시 뒤 다시 시도해 주세요.'));
				if (o.pager) o.pager.innerHTML = '';
				return;
			}
			if (forced === 'empty' || !state.items.length) {
				o.list.innerHTML = wrapMsg(Kit.stateMessage(false, o.empty || '조건에 맞는 글이 없습니다. 검색어나 분류를 바꿔 보세요.'));
				if (o.pager) o.pager.innerHTML = '';
				return;
			}
			var slice = state.items.slice((state.page - 1) * per, state.page * per);
			o.list.innerHTML = slice.map(o.render).join('');
			Array.prototype.forEach.call(o.list.children, function (li) { li.classList.add('stagger_item'); });
			Kit.stagger(o.list);
			if (o.pager) o.pager.innerHTML = pagerHtml(state.page, total);
		}
		function load(scroll) {
			var forced = Kit.forcedState();
			if (!isTable) o.list.innerHTML = skel(Math.min(per, 4));
			o.list.setAttribute('aria-busy', 'true');
			var wait = forced === 'loading' ? 600000 : (state.first ? 380 : 260);
			App.fakeFetch(null, wait).then(function () {
				o.list.removeAttribute('aria-busy');
				paint();
				if (scroll && o.top) o.top.scrollIntoView({ block: 'start' });
			});
			state.first = false;
		}
		if (o.pager) {
			o.pager.addEventListener('click', function (ev) {
				var b = ev.target.closest('[data-go]');
				if (!b || b.disabled) return;
				state.page = Number(b.getAttribute('data-go'));
				load(true);
			});
		}
		o.list.addEventListener('click', function (ev) { if (ev.target.closest('[data-retry]')) load(); });
		load();
		return {
			set: function (items) { state.items = items; state.page = 1; load(); },
			go: function (p) { state.page = p; load(true); }
		};
	}

	/* ---------- 검색 · 칩 ---------- */
	function bindSearch(form, fn) {
		if (!form) return;
		var input = form.querySelector('input[type="search"], input[name="q"]');
		var q = App.getParam('q');
		if (q && input) input.value = q;
		form.addEventListener('submit', function (ev) { ev.preventDefault(); fn(input ? input.value.trim() : ''); });
	}
	function bindChips(wrap, fn) {
		if (!wrap) return;
		wrap.addEventListener('click', function (ev) {
			var b = ev.target.closest('.cate_chip');
			if (!b) return;
			App.qa('.cate_chip', wrap).forEach(function (c) { c.setAttribute('aria-pressed', c === b ? 'true' : 'false'); });
			fn(b.getAttribute('data-value') || '');
		});
	}
	function chips(list, key, counts) {
		return list.map(function (c, i) {
			var v = c[0], label = c[1];
			return '<button type="button" class="cate_chip" data-value="' + e(v) + '" aria-pressed="' + (i === 0 ? 'true' : 'false') + '">' + e(label) +
				(counts ? '<span>' + (counts[v] || 0) + '</span>' : '') + '</button>';
		}).join('');
	}
	function countBy(items, key) {
		var out = { '': items.length };
		items.forEach(function (it) { out[it[key]] = (out[it[key]] || 0) + 1; });
		return out;
	}

	/* ---------- 폼 검사 ---------- */
	var CHECKS = {
		email: [/^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/, '이메일 형식이 맞지 않습니다. 예) name@example.com'],
		phone: [/^01[016789]-?\d{3,4}-?\d{4}$/, '휴대전화 번호 형식이 맞지 않습니다. 예) 010-1234-5678'],
		pw: [/^(?=.*[A-Za-z])(?=.*\d)(?=.*[^A-Za-z\d]).{8,16}$/, '영문 · 숫자 · 특수문자를 섞어 8~16자로 입력해 주세요.'],
		id: [/^[a-z][a-z0-9]{4,11}$/, '영문 소문자로 시작하는 5~12자(영문 소문자 · 숫자)로 입력해 주세요.'],
		birth: [/^(19|20)\d{2}-(0[1-9]|1[0-2])-(0[1-9]|[12]\d|3[01])$/, '생년월일을 예) 1975-03-08 처럼 입력해 주세요.']
	};
	function labelOf(f) {
		var l = f.id && document.querySelector('label[for="' + f.id + '"]');
		if (f.getAttribute('data-label')) return f.getAttribute('data-label');
		if (l) return l.textContent.replace(/[*\s]+$/, '').replace('필수', '').trim();
		var lg = f.closest('fieldset') && f.closest('fieldset').querySelector('legend');
		return lg ? lg.textContent.trim() : '항목';
	}
	function errBox(f) {
		var id = (f.id || f.name) + '_err';
		var box = document.getElementById(id);
		if (!box) {
			box = document.createElement('p');
			box.className = 'form_err';
			box.id = id;
			var host = f.closest('.designFile, .input_group, .pw_field, .radio_group, .pick_group') || f;
			host.insertAdjacentElement('afterend', box);
		}
		return box;
	}
	function setError(f, msg) {
		var group = f.type === 'radio' || f.type === 'checkbox' ? App.qa('[name="' + f.name + '"]', f.form) : [f];
		if (!msg) {
			group.forEach(function (x) { x.removeAttribute('aria-invalid'); });
			var old = document.getElementById((f.id || f.name) + '_err');
			if (old) old.remove();
			group.forEach(function (x) {
				var d = (x.getAttribute('aria-describedby') || '').split(' ').filter(function (t) { return t && t !== (f.id || f.name) + '_err'; });
				d.length ? x.setAttribute('aria-describedby', d.join(' ')) : x.removeAttribute('aria-describedby');
			});
			return;
		}
		var box = errBox(f);
		box.innerHTML = ic('circle-alert') + e(msg);
		group.forEach(function (x) {
			x.setAttribute('aria-invalid', 'true');
			var d = (x.getAttribute('aria-describedby') || '').split(' ').filter(Boolean);
			if (d.indexOf(box.id) < 0) d.push(box.id);
			x.setAttribute('aria-describedby', d.join(' '));
		});
	}
	function checkField(f) {
		if (f.disabled || f.type === 'hidden' || f.closest('[hidden]')) return '';
		var v = f.type === 'checkbox' || f.type === 'radio' ? null : f.value.trim();
		var name = labelOf(f);
		if (f.required) {
			if (f.type === 'checkbox' && !f.checked) return josa(name, '에/에') + ' 동의해 주세요.';
			if (f.type === 'radio' && !f.form.querySelector('[name="' + f.name + '"]:checked')) return josa(name, '을/를') + ' 골라 주세요.';
			if (f.type === 'file' && !f.files.length) return josa(name, '을/를') + ' 첨부해 주세요.';
			if (v === '') return josa(name, '을/를') + (f.tagName === 'SELECT' ? ' 골라 주세요.' : ' 입력해 주세요.');
		}
		var rule = f.getAttribute('data-check');
		if (v && rule) {
			if (rule.indexOf('same:') === 0) {
				var other = document.querySelector(rule.slice(5));
				if (other && other.value !== f.value) return '비밀번호가 서로 다릅니다.';
			} else if (CHECKS[rule] && !CHECKS[rule][0].test(v)) return CHECKS[rule][1];
		}
		if (v && f.minLength > 0 && v.length < f.minLength) return f.minLength + '자 이상 입력해 주세요. (지금 ' + v.length + '자)';
		if (f.getAttribute('data-need')) {
			var need = document.getElementById(f.getAttribute('data-need'));
			if (need && need.getAttribute('data-ok') !== 'true') return need.getAttribute('data-need-msg') || '확인을 해 주세요.';
		}
		return '';
	}
	function checkForm(form, scope) {
		var first = null, seen = {};
		App.qa('input, select, textarea', scope || form).forEach(function (f) {
			if ((f.type === 'radio') && seen[f.name]) return;
			seen[f.name] = true;
			var m = checkField(f);
			setError(f, m);
			if (m && !first) first = f;
		});
		if (first) {
			first.focus();
			App.toast('입력한 내용을 확인해 주세요.');
			return false;
		}
		return true;
	}
	function liveCheck(form) {
		/* 오류는 칸을 떠날 때 보여 주고, 지우는 것은 입력 중에 한다 (떠날 때 지우면 버튼이 움직여 누른 자리에 없게 된다) */
		form.addEventListener('focusout', function (ev) {
			var f = ev.target;
			if (!f.matches('input, select, textarea') || f.type === 'checkbox' || f.type === 'radio') return;
			if (f.value.trim() === '' && !f.hasAttribute('aria-invalid')) return;
			var m = checkField(f);
			if (m) setError(f, m);
		});
		form.addEventListener('input', function (ev) {
			var f = ev.target;
			if (f.hasAttribute('aria-invalid') && !checkField(f)) setError(f, '');
		});
		form.addEventListener('change', function (ev) {
			var f = ev.target;
			if (f.hasAttribute('aria-invalid')) setError(f, checkField(f));
		});
	}

	/* ---------- 약관 동의 ---------- */
	function initAgree(wrap) {
		if (!wrap) return;
		var all = wrap.querySelector('[data-agree-all]');
		var each = App.qa('[data-agree]', wrap);
		all.addEventListener('change', function () {
			each.forEach(function (c) { c.checked = all.checked; if (c.hasAttribute('aria-invalid')) setError(c, ''); });
		});
		each.forEach(function (c) { c.addEventListener('change', function () { all.checked = each.every(function (x) { return x.checked; }); }); });
		App.qa('.policy_toggle', wrap).forEach(function (b) {
			var p = document.getElementById(b.getAttribute('aria-controls'));
			b.addEventListener('click', function () {
				var open = b.getAttribute('aria-expanded') !== 'true';
				b.setAttribute('aria-expanded', open ? 'true' : 'false');
				b.querySelector('span').textContent = open ? '접기' : '내용 보기';
				Kit.slidePanel(p, open);
			});
		});
	}

	/* ---------- 확인 창 ---------- */
	function confirmBox(msg, okText, danger, title) {
		return new Promise(function (resolve) {
			var dim = document.getElementById('confirm_pop');
			if (!dim) { resolve(false); return; }
			dim.querySelector('.popup_tit').textContent = title || '확인해 주세요';
			dim.querySelector('[data-confirm-msg]').textContent = msg;
			var ok = dim.querySelector('[data-confirm-ok]'), no = dim.querySelector('[data-confirm-no]');
			ok.textContent = okText || '확인';
			ok.className = 'btn ' + (danger ? 'btn-danger' : 'btn-primary');
			App.openModal(dim);
			setTimeout(function () { no.focus(); }, 30);
			function done(v) {
				ok.removeEventListener('click', yes); no.removeEventListener('click', nay);
				dim.removeEventListener('click', out); dim.removeEventListener('keydown', key);
				App.closeModal(dim);
				resolve(v);
			}
			function yes() { done(true); }
			function nay() { done(false); }
			function out(ev) { if (ev.target === dim) done(false); }
			function key(ev) { if (ev.key === 'Escape') done(false); }
			ok.addEventListener('click', yes); no.addEventListener('click', nay);
			dim.addEventListener('click', out); dim.addEventListener('keydown', key);
		});
	}

	/* ---------- 단계 ---------- */
	function goStep(wrap, n) {
		var steps = App.qa('.step_list li', wrap), panels = App.qa('.step_panel', wrap);
		steps.forEach(function (s, i) {
			if (i < n - 1) s.setAttribute('data-done', ''); else s.removeAttribute('data-done');
			if (i === n - 1) s.setAttribute('aria-current', 'step'); else s.removeAttribute('aria-current');
		});
		var next = panels[n - 1];
		var olds = panels.filter(function (p) { return p !== next && !p.hidden; });
		Promise.all(olds.map(App.hide)).then(function () {
			App.show(next);
			var t = next.querySelector('.step_tit, h2');
			if (t) { t.setAttribute('tabindex', '-1'); t.focus({ preventScroll: true }); }
		});
		var top = wrap.querySelector('.step_list') || wrap;
		top.scrollIntoView({ block: 'start' });
	}

	/* ---------- 첨부 · 파일 칸 ---------- */
	function fileBtn(f) {
		return '<li><button type="button" data-soon-file>' + ic('download') + '<span>' + e(f[0]) + '</span><small>' + e(f[1]) + '</small></button></li>';
	}
	function initFiles(scope) {
		App.qa('.designFile input[type="file"]', scope).forEach(function (inp) {
			var box = inp.closest('.designFile'), name = box.querySelector('.file_name');
			var max = Number(inp.getAttribute('data-max-mb') || 10);
			inp.addEventListener('change', function () {
				var f = inp.files[0];
				if (f && f.size > max * 1024 * 1024) {
					inp.value = '';
					setError(inp, max + 'MB 이하 파일만 올릴 수 있습니다.');
					f = null;
				} else setError(inp, '');
				name.textContent = f ? f.name + ' (' + (f.size / 1024 / 1024).toFixed(1) + 'MB)' : '선택한 파일 없음';
				box.classList.toggle('file_on', !!f);
			});
		});
		document.addEventListener('click', function (ev) {
			if (ev.target.closest('[data-soon-file]')) App.toast('시안에서는 파일을 내려받지 않습니다.');
		});
	}

	/* ---------- 아코디언 (FAQ) ---------- */
	function initAcc(list) {
		if (!list) return;
		list.addEventListener('click', function (ev) {
			var b = ev.target.closest('.faq_q');
			if (!b) return;
			var open = b.getAttribute('aria-expanded') !== 'true';
			b.setAttribute('aria-expanded', open ? 'true' : 'false');
			Kit.slidePanel(document.getElementById(b.getAttribute('aria-controls')), open);
		});
	}

	/* ---------- 비밀번호 칸 ---------- */
	function initPw(scope) {
		App.qa('.pw_field', scope).forEach(function (w) {
			var inp = w.querySelector('input'), t = w.querySelector('.pw_toggle'), caps = w.parentElement.querySelector('.caps_msg');
			if (t) t.addEventListener('click', function () {
				var show = inp.type === 'password';
				inp.type = show ? 'text' : 'password';
				t.setAttribute('aria-pressed', show ? 'true' : 'false');
				t.setAttribute('aria-label', show ? '비밀번호 숨기기' : '비밀번호 보기');
				t.innerHTML = ic(show ? 'eye-off' : 'eye');
			});
			if (caps) ['keydown', 'keyup'].forEach(function (k) {
				inp.addEventListener(k, function (ev) {
					if (!ev.getModifierState) return;
					var on = ev.getModifierState('CapsLock');
					on && caps.hidden ? App.show(caps) : (!on && !caps.hidden ? App.hide(caps) : null);
				});
			});
		});
	}
	function pwLevel(v) {
		var n = 0;
		if (v.length >= 8) n++;
		if (/[A-Za-z]/.test(v) && /\d/.test(v)) n++;
		if (/[^A-Za-z\d]/.test(v)) n++;
		if (v.length >= 12) n++;
		return v ? Math.max(1, n) : 0;
	}

	/* ---------- 목록 한 줄 그리기 ---------- */
	var STATE_TXT = { ing: '접수 중', soon: '마감 임박', wait: '대기 접수', end: '마감' };
	function courseRow(q) {
		return function (c) {
			var days = c.type === 'oneday' ? '<b>' + e(c.date) + '</b><span>' + e(c.dow) + '</span>' : '<b>' + e(c.start) + '</b><span>개강</span>';
			if (c.type === 'online') days = '<b>' + e(c.len) + '</b><span>영상 길이</span>';
			return '<li><a href="' + url('regularDetail', { id: c.id }) + '">' +
				'<span class="row_lead">' + days + '</span>' +
				'<span class="row_body"><span class="row_top"><span class="cate">' + e(c.cate) + '</span>' +
				(c.type === 'online' ? '<span class="badge">상시 수강</span>' : '<span class="badge state ' + e(c.state) + '">' + STATE_TXT[c.state] + '</span>') + '</span>' +
				'<strong data-vt="item_tit">' + mark(c.tit, q) + '</strong>' +
				'<span class="row_meta"><span>' + ic('clock') + e(c.when) + '</span><span>' + ic('map-pin') + e(c.place) + '</span><span>' + ic('user') + e(c.teacher) + '</span></span></span>' +
				'<span class="row_end"><b>' + (c.fee ? won(c.fee) : '무료') + '</b><span class="total">' + e(c.seatTxt) + '</span>' + ic('arrow-right') + '</span></a></li>';
		};
	}
	function boardRow(detail, q) {
		return function (n) {
			return '<tr' + (n.pin ? ' class="pin"' : '') + '><td class="m_hide">' + (n.pin ? '<span class="badge bbs_badge">고정</span>' : n.no) + '</td>' +
				'<td class="pc_col">' + e(n.cate) + '</td>' +
				'<td class="tit"><a href="' + url(detail, { id: n.id }) + '"><span data-vt="item_tit">' + mark(n.tit, q) + '</span>' + (n.files && n.files.length ? ic('paperclip') + '<span class="sr_only">첨부 있음</span>' : '') + '</a></td>' +
				'<td class="pc_col">' + e(n.writer) + '</td><td>' + e(n.date) + '</td><td class="m_hide">' + e(n.view) + '</td></tr>';
		};
	}

	/* ---------- 목록 화면 : 칩 · 검색 · 거르기 → initList ---------- */
	function boardPage(o) {
		var g = function (id) { return document.getElementById(id); };
		var st = { cate: App.getParam('cate') || '', q: App.getParam('q') || '' };
		var chipsEl = g('cate_list');
		if (chipsEl && o.chips) {
			chipsEl.innerHTML = chips(o.chips, o.chipKey, countBy(o.items, o.chipKey));
			if (st.cate) App.qa('.cate_chip', chipsEl).forEach(function (c) { c.setAttribute('aria-pressed', c.getAttribute('data-value') === st.cate ? 'true' : 'false'); });
			bindChips(chipsEl, function (v) { st.cate = v; apply(); });
		} else if (chipsEl) chipsEl.remove();
		var L = initList({
			list: g('list'), count: g('list_count'), pager: g('pager'), top: g('list_top') || g('list'),
			per: o.per || 8, cols: 6, empty: o.empty,
			items: filter(), render: function (it) { return o.row(it, st.q); }
		});
		function filter() {
			var q = st.q.toLowerCase();
			var keys = o.keys ? o.keys() : ['tit'];
			return o.items.filter(function (it) {
				if (o.chipKey && st.cate && it[o.chipKey] !== st.cate) return false;
				if (q && !keys.some(function (k) { return String(Array.isArray(it[k]) ? it[k].join(' ') : it[k] || '').toLowerCase().indexOf(q) > -1; })) return false;
				return !o.extra || o.extra(it);
			}).sort(function (a, b) { return (b.pin ? 1 : 0) - (a.pin ? 1 : 0); });
		}
		function apply() {
			var s = new URLSearchParams(location.search);
			['q', 'cate'].forEach(function (k) { st[k] ? s.set(k, st[k]) : s.delete(k); });
			history.replaceState(null, '', location.pathname + (s.toString() ? '?' + s : ''));
			L.set(filter());
		}
		bindSearch(g('search_form'), function (q) { st.q = q; apply(); });
		return { apply: apply, st: st };
	}

	/* ---------- 상세 화면 : ?id= · 제목 · 이전/다음 · 목록 ---------- */
	function detailPage(o) {
		var id = App.getParam('id');
		var list = o.items, i = 0;
		list.forEach(function (it, n) { if (it.id === id) i = n; });
		var it = list[i];
		document.title = (o.tit ? o.tit(it) : it.tit) + ' | 가람시 평생학습관';
		document.getElementById('view').innerHTML = o.render(it);
		var pg = document.getElementById('view_paging');
		var prev = list[i - 1], next = list[i + 1];
		function line(lbl, icon, x) {
			return '<div><dt>' + ic(icon) + lbl + '</dt><dd>' + (x ? '<a href="' + url(o.detail, { id: x.id }) + '">' + e(o.tit ? o.tit(x) : x.tit) + '</a>' : '<span>' + lbl + '이 없습니다.</span>') + '</dd></div>';
		}
		if (pg) pg.innerHTML = o.noPaging ? '' : line('이전 글', 'chevron-up', prev) + line('다음 글', 'chevron-down', next);
		var back = document.getElementById('to_list');
		if (back) back.setAttribute('href', url(o.list));
		var btns = document.getElementById('view_btns');
		if (btns && o.buttons) btns.innerHTML = o.buttons(it);
		return it;
	}
	function viewHead(cate, badges, tit, info) {
		return '<header class="bbsView_header"><div class="bbsView_tit"><span class="row_top">' + (cate ? '<span class="cate">' + e(cate) + '</span>' : '') + (badges || '') + '</span>' +
			'<h2 data-vt-target="item_tit">' + e(tit) + '</h2></div><div class="bbsView_info">' +
			info.map(function (x) { return '<dl><dt>' + e(x[0]) + '</dt><dd>' + e(x[1]) + '</dd></dl>'; }).join('') + '</div></header>';
	}
	function viewFiles(files) {
		if (!files || !files.length) return '';
		return '<div class="bbsView_file"><b>첨부 ' + files.length + '</b><ul class="file_list">' + files.map(fileBtn).join('') + '</ul></div>';
	}
	function paras(arr) { return arr.map(function (p) { return '<p>' + e(p) + '</p>'; }).join(''); }


	/* ---------- 시안 2 : 사진 카드 · 메인 조각 ---------- */
	function img(name) { return Kit.imgPath('sian_2/' + name + '.jpg'); }
	function wonOr(n) { return n ? won(n) : '무료'; }
	function arw() { return '<span class="btn_arw">' + ic('arrow-right') + '</span>'; }
	function find(id) { return MOCK.courses.filter(function (c) { return c.id === id; })[0]; }
	var V2 = {
		img: img, arw: arw, find: find,
		spaceRow: function (r) {
			var slot = {
				able: function () { return '<span class="slot able">' + ic('circle-check') + '예약 가능</span>'; },
				used: function () { return '<span class="slot used">' + ic('circle-minus') + '대관 중</span>'; },
				'class': function (t) { return '<span class="slot class">' + ic('book-open') + e(t) + '</span>'; }
			};
			return '<tr><th scope="row">' + e(r.name) + '<span>' + e(r.info) + '</span></th>' +
				r.slots.map(function (s) {
					return '<td' + (s[0] === 'able' ? ' class="on"' : '') + '>' + slot[s[0]](s[1]) + '</td>';
				}).join('') + '</tr>';
		},
		courseRow: function (q) {
			return function (c) {
				var lead = c.type === 'online' ? '<span class="badge on_photo">' + ic('play') + c.len + '</span>'
					: '<span class="badge on_photo state ' + e(c.state) + '">' + STATE_TXT[c.state] + ' · ' + e(c.seatTxt) + '</span>';
				var when = c.type === 'oneday' ? c.date + ' ' + c.dow + ' · ' + c.when.slice(2) : c.when;
				return '<li><a href="' + url('regularDetail', { id: c.id }) + '" class="photo_card"><div class="card_img">' + lead +
					'<img src="' + img(MOCK.photo[c.id]) + '" alt="" loading="lazy" data-vt="item_img"></div>' +
					'<div class="card_body"><span class="cate">' + e(c.cate) + '</span><strong data-vt="item_tit">' + mark(c.tit, q) + '</strong>' +
					'<dl class="card_info"><div><dt>때</dt><dd>' + e(when) + '</dd></div><div><dt>강사</dt><dd>' + e(c.teacher) + '</dd></div><div><dt>수강료</dt><dd>' + wonOr(c.fee) + '</dd></div></dl></div></a></li>';
			};
		},
		courseCard: function (c) {
			return '<div class="swiper-slide"><a href="' + url('regularDetail', { id: c.id }) + '" class="photo_card">' +
				'<div class="card_img"><span class="badge on_photo state ' + e(c.state) + '">' + STATE_TXT[c.state] + ' · ' + e(c.seatTxt) + '</span>' +
				'<img src="' + img(MOCK.photo[c.id]) + '" alt="" width="1000" height="667" loading="lazy" data-vt="item_img"></div>' +
				'<div class="card_body"><span class="cate">' + e(c.cate) + '</span><strong>' + e(c.tit) + '</strong>' +
				'<dl class="card_info"><div><dt>기간</dt><dd>' + e(c.period) + '</dd></div><div><dt>수강료</dt><dd>' + wonOr(c.fee) + '</dd></div></dl></div></a></div>';
		},
		finderRow: function (id, i) {
			var c = find(id);
			var when = c.type === 'online' ? '온라인 · ' + c.len : c.when;
			return '<li class="stagger_item"><a href="' + url('regularDetail', { id: c.id }) + '"><span class="row_num">' + (i + 1) + '</span>' +
				'<span class="row_body"><span class="cate">' + e(c.cate) + '</span><strong>' + e(c.tit) + '</strong>' +
				'<span class="row_meta">' + e(when) + ' · ' + wonOr(c.fee) + '</span></span>' + ic('arrow-right') + '</a></li>';
		},
		onedayRow: function (c) {
			var closed = c.state === 'end';
			return '<li' + (closed ? ' class="closed"' : '') + '><span class="oneday_date"><b>' + e(c.date) + '</b><span>' + e(c.dow) + '</span></span>' +
				'<span class="oneday_body"><span class="cate">' + e(c.cate) + '</span><strong>' + e(c.tit) + '</strong>' +
				'<p><span>' + ic('clock') + e(c.when) + '</span><span>' + ic('map-pin') + e(c.place) + '</span><span>' + wonOr(c.fee) + '</span></p></span>' +
				'<span class="oneday_end"><span class="badge state ' + e(c.state) + '">' + STATE_TXT[c.state] + '</span>' + (closed ? '' : '<small>' + e(c.seatTxt) + '</small>') +
				(closed ? '' : '<a href="' + url('regularForm', { id: c.id }) + '" class="btn btn-light sm">신청<span class="sr_only"> — ' + e(c.tit) + '</span>' + arw() + '</a>') + '</span></li>';
		},
		spaceTile: function (r, big) {
			var free = r.slots.filter(function (s) { return s[0] === 'able'; }).length;
			return '<a class="space_tile' + (big ? ' space_big' : '') + '" href="' + url('rentalForm', { room: r.id }) + '"><img src="' + img(MOCK.photo[r.id]) + '" alt="" loading="lazy">' +
				'<span class="badge on_photo">' + ic('circle-check') + '오늘 빈 시간 ' + free + '타임</span>' +
				'<span class="space_cap"><span><small>' + e(r.info) + ' · ' + wonOr(r.fee) + '/시간</small><strong>' + e(r.name) + '</strong></span>' + arw() + '</span></a>';
		},
		clubTab: function (k, i) {
			return '<button type="button" role="tab" id="club_tab_' + i + '" aria-controls="club_panel_' + i + '" aria-selected="' + (i === 0) + '"' + (i ? ' tabindex="-1"' : '') + '>' +
				'<span><strong>' + e(k.tit) + '</strong><small>' + e(k.cate) + ' · 회원 ' + k.members + '명</small></span>' + ic('arrow-right') + '</button>';
		},
		clubPanel: function (k, i) {
			return '<div role="tabpanel" class="club_panel" id="club_panel_' + i + '" aria-labelledby="club_tab_' + i + '" tabindex="0"' + (i ? ' hidden' : '') + '>' +
				'<div class="club_img"><img src="' + img(MOCK.photo[k.id]) + '" alt="" loading="lazy"></div>' +
				'<div class="club_info"><span>' + (k.recruit ? '<span class="badge state ing">회원 모집 중</span>' : '<span class="badge state end">지금은 모집 안 함</span>') + '</span>' +
				'<h3>' + e(k.tit) + '</h3><p>' + e(k.exp) + '</p>' +
				'<dl class="card_info"><div><dt>모임</dt><dd>' + e(k.meet) + '</dd></div><div><dt>장소</dt><dd>' + e(k.place) + '</dd></div><div><dt>등록</dt><dd>' + e(k.since) + '년 · 대표 ' + e(k.leader) + '</dd></div></dl>' +
				'<a href="' + url(k.recruit ? 'qnaForm' : 'clubNewsList') + '" class="btn btn-primary">' + (k.recruit ? '가입 문의하기' : '활동 소식 보기') + arw() + '</a></div></div>';
		},
		newsCard: function (n) {
			return '<li><a href="' + url('clubNewsList') + '" class="photo_card"><div class="card_img"><img src="' + img(n.photo) + '" alt="" loading="lazy"></div>' +
				'<div class="card_body"><span class="cate">' + e(n.cate) + '</span><strong>' + e(n.tit) + '</strong><p class="card_date">' + e(n.date) + '</p></div></a></li>';
		},
		noticeRow: function (n) {
			return '<li class="stagger_item"><a href="' + url('noticeDetail', { id: n.id }) + '">' + (n.pin ? '<span class="badge state soon">중요</span>' : '<span class="badge">' + e(n.cate) + '</span>') +
				'<strong>' + e(n.tit) + '</strong><span class="date">' + e(n.date.slice(5)) + '</span></a></li>';
		},
		resourceRow: function (r) {
			return '<li class="stagger_item"><a href="' + url('archiveDetail', { id: r.id }) + '"><span class="badge">' + e(r.type) + '</span><strong>' + e(r.tit) + '</strong><span class="date">' + e(r.date.slice(5)) + '</span></a></li>';
		},
		faqRow: function (f) {
			return '<li class="stagger_item"><a href="' + url('faq') + '"><span class="badge">Q</span><strong>' + e(f.q) + '</strong><span class="date">' + ic('arrow-right') + '</span></a></li>';
		}
	};

	/* ---------- 서브 이동 띠 : 1단계 · 2단계 펼침 목록 (App.show / hide) ---------- */
	function initSubDrop() {
		var btns = App.qa('.sub_drop_btn');
		function close(b, back) {
			b.setAttribute('aria-expanded', 'false');
			App.hide(document.getElementById(b.getAttribute('aria-controls')));
			if (back) b.focus();
		}
		btns.forEach(function (b) {
			b.addEventListener('click', function () {
				var open = b.getAttribute('aria-expanded') !== 'true';
				btns.forEach(function (x) { if (x !== b && x.getAttribute('aria-expanded') === 'true') close(x); });
				if (open) { b.setAttribute('aria-expanded', 'true'); App.show(document.getElementById(b.getAttribute('aria-controls'))); }
				else close(b);
			});
			b.parentElement.addEventListener('keydown', function (ev) {
				if (ev.key === 'Escape' && b.getAttribute('aria-expanded') === 'true') { ev.stopPropagation(); close(b, true); }
			});
			b.parentElement.addEventListener('focusout', function (ev) {
				if (!b.parentElement.contains(ev.relatedTarget) && b.getAttribute('aria-expanded') === 'true') close(b);
			});
		});
		document.addEventListener('click', function (ev) {
			btns.forEach(function (b) { if (!b.parentElement.contains(ev.target) && b.getAttribute('aria-expanded') === 'true') close(b); });
		});
	}
	document.addEventListener('DOMContentLoaded', initSubDrop);

	/* ---------- 묶음 ---------- */
	var UI = {
		boardPage: boardPage, detailPage: detailPage, viewHead: viewHead, viewFiles: viewFiles, paras: paras,
		ROUTES: ROUTES, url: url, user: user, login: login, logout: logout, needLogin: needLogin,
		josa: josa, mark: mark, won: won,
		initSub: initSub, initList: initList, bindSearch: bindSearch, bindChips: bindChips, chips: chips, countBy: countBy,
		checkForm: checkForm, liveCheck: liveCheck, setError: setError, initAgree: initAgree, confirm: confirmBox,
		goStep: goStep, fileBtn: fileBtn, initFiles: initFiles, initAcc: initAcc, initPw: initPw, pwLevel: pwLevel,
		courseRow: courseRow, boardRow: boardRow, STATE_TXT: STATE_TXT
	};

	Object.keys(V2).forEach(function (k) { UI[k] = V2[k]; });
	window.UI = UI;
	document.addEventListener('DOMContentLoaded', initSub);
})();
