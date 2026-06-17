/* Dashboard с персональной статистикой пользователя */

function escapeHtml(str) { if (!str) return ''; const d = document.createElement('div'); d.textContent = String(str); return d.innerHTML; }

// Пагинация таблицы стран (новый фронт)
let dashboardCountryPage = 1;
let dashboardCountryPageSize = 25;
let dashboardCountries = [];

// Якоря карты берутся из country-map-anchors.js (getCountryMapAnchor)
function computeMapPoints(countries) {
    const stage = document.getElementById('map-stage');
    const aspect = 784.077 / 458.627;
    let w = 1280, h = 360;
    if (stage) {
        const r = stage.getBoundingClientRect();
        if (r.width > 0 && r.height > 0) { w = r.width; h = r.height; }
    }
    const safeW = Math.max(w, 320);
    const safeH = Math.max(h, 180);
    const mapW = safeW < safeH * aspect ? safeW : safeH * aspect;
    const mapH = safeH < safeW / aspect ? safeH : safeW / aspect;
    const leftOff = (safeW - mapW) / 2;
    const topOff = (safeH - mapH) / 2;
    return countries.map(function (p) {
        const anchor = getCountryMapAnchor(p.country);
        const ax = Math.max(0, Math.min(100, anchor.x));
        const ay = Math.max(0, Math.min(100, anchor.y));
        const renderX = ((leftOff + (ax / 100) * mapW) / safeW) * 100;
        const renderY = ((topOff + (ay / 100) * mapH) / safeH) * 100;
        return { code: p.country, logs: p.count, renderX: Number(renderX.toFixed(2)), renderY: Number(renderY.toFixed(2)) };
    });
}

// ---------- Загрузка данных с сервера ----------
async function loadDashboardData() {
    try {
        const token = localStorage.getItem('authToken');
        if (!token) {
            console.error('Authorization token not found');
            return;
        }

        const response = await fetch('/api/dashboard/stats', {
            headers: {
                'Authorization': `Bearer ${token}`,
                'Content-Type': 'application/json'
            }
        });

        if (!response.ok) {
            throw new Error(`HTTP error! status: ${response.status}`);
        }

        const data = await response.json();
        dashboardCountries = data.countries || [];

        // Обновляем статистику
        updateStats(data.stats);

        // Обновляем таблицу стран (старый и новый фронт)
        updateCountriesTable(data.countries);

        // Новый фронт: таблица с пагинацией и карта
        renderCountryTableNew();
        renderMap(data.countries || []);

    } catch (error) {
        console.error('Error loading dashboard data:', error);
        showDefaultData();
    }
}

// ---------- Обновление статистики ----------
function updateStats(stats) {
    // Старый фронт: .stats .stat .sval
    const totalLogsEl = document.querySelector('.stats .stat:nth-child(1) .sval');
    const passwordsEl = document.querySelector('.stats .stat:nth-child(2) .sval');
    const cookiesEl = document.querySelector('.stats .stat:nth-child(3) .sval');
    const walletsEl = document.querySelector('.stats .stat:nth-child(4) .sval');
    
    if (totalLogsEl) {
        totalLogsEl.textContent = stats.totalLogs;
        totalLogsEl.classList.add('loaded');
    }
    if (passwordsEl) {
        passwordsEl.textContent = formatNumber(stats.passwordsCount);
        passwordsEl.classList.add('loaded');
    }
    if (cookiesEl) {
        cookiesEl.textContent = formatNumber(stats.cookiesCount);
        cookiesEl.classList.add('loaded');
    }
    if (walletsEl) {
        walletsEl.textContent = stats.walletFiles;
        walletsEl.classList.add('loaded');
    }

    // Новый фронт: #stats-list (статистика карточками)
    const statsList = document.getElementById('stats-list');
    if (statsList) {
        const items = [
            { label: 'Total Logs', note: 'for all time', value: String(stats.totalLogs || 0) },
            { label: 'Passwords', note: 'Total password in logs', value: formatNumber(stats.passwordsCount || 0) },
            { label: 'Cookies', note: 'Total cookies in logs', value: formatNumber(stats.cookiesCount || 0) },
            { label: 'Wallet Files', note: 'Total wallet files', value: String(stats.walletFiles || 0) }
        ];
        statsList.innerHTML = items.map(function (s) {
            return '<article class="stats-row"><div class="stats-row-top"><span class="stats-icon"></span><strong>' + escapeHtml(s.label) + '</strong></div><b>' + escapeHtml(s.value) + '</b><small>' + escapeHtml(s.note) + '</small></article>';
        }).join('');
    }
}

// ---------- Обновление таблицы стран (старый фронт: #countryTable) ----------
function updateCountriesTable(countries) {
    const tbody = document.getElementById('countryTable');
    if (tbody) {
        if (countries.length === 0) {
            tbody.innerHTML = '<tr><td colspan="2" style="text-align: center; color: #666;">No data</td></tr>';
        } else {
            tbody.innerHTML = countries.map(country =>
                `<tr><td>${escapeHtml(country.country)}</td><td>${escapeHtml(String(country.count))}</td></tr>`
            ).join('');
        }
        tbody.classList.add('loaded');
    }
}

// Новый фронт: #country-tbody, пагинация, Total pill
function renderCountryTableNew() {
    const tbody = document.getElementById('country-tbody');
    if (!tbody) return;

    const total = dashboardCountries.length;
    const start = (dashboardCountryPage - 1) * dashboardCountryPageSize;
    const slice = dashboardCountries.slice(start, start + dashboardCountryPageSize);
    const totalLogs = dashboardCountries.reduce(function (s, c) { return s + (c.count || 0); }, 0);

    if (slice.length === 0) {
        tbody.innerHTML = '<tr><td colspan="4" class="table-meta">No countries found.</td></tr>';
    } else {
        tbody.innerHTML = slice.map(function (c, i) {
            const rank = start + i + 1;
            const pct = totalLogs > 0 ? Math.min(100, (c.count / totalLogs) * 100) : 0;
            return '<tr><td class="country-rank">#' + rank + '</td><td><span class="country-code-pill">' + (c.country || '') + '</span></td><td class="country-volume"><span class="country-volume-track"><span class="country-volume-fill" style="width:' + pct + '%"></span></span></td><td class="country-logs">' + (c.count || 0) + '</td></tr>';
        }).join('');
    }

    const pill = document.getElementById('country-total-pill');
    if (pill) pill.textContent = 'Total: ' + total;

    const pag = document.getElementById('country-pagination');
    if (pag) {
        const totalPages = Math.max(1, Math.ceil(total / dashboardCountryPageSize));
        const cur = dashboardCountryPage;
        const pages = totalPages <= 3 ? Array.from({ length: totalPages }, function (_, i) { return i + 1; }) : [Math.max(1, cur - 1), cur, Math.min(totalPages, cur + 1)].filter(function (v, i, a) { return a.indexOf(v) === i; });
        pag.innerHTML = '<button type="button" ' + (cur <= 1 ? 'disabled' : '') + ' data-page="1">First</button><button type="button" ' + (cur <= 1 ? 'disabled' : '') + ' data-page="' + (cur - 1) + '">Prev</button>' +
            pages.map(function (p) { return '<button type="button" class="' + (p === cur ? 'active' : '') + '" data-page="' + p + '">' + p + '</button>'; }).join('') +
            '<button type="button" ' + (cur >= totalPages ? 'disabled' : '') + ' data-page="' + (cur + 1) + '">Next</button><button type="button" ' + (cur >= totalPages ? 'disabled' : '') + ' data-page="' + totalPages + '">Last</button>';
        pag.querySelectorAll('button[data-page]').forEach(function (btn) {
            btn.onclick = function () {
                dashboardCountryPage = parseInt(btn.getAttribute('data-page'), 10);
                renderCountryTableNew();
            };
        });
    }
}

// Новый фронт: карта #map-dots
function renderMap(countries) {
    const dots = document.getElementById('map-dots');
    if (!dots) return;
    if (countries.length === 0) {
        dots.innerHTML = '';
        return;
    }
    const points = computeMapPoints(countries);
    dots.innerHTML = points.map(function (p) {
        return '<div class="map-dot" style="left:' + p.renderX + '%;top:' + p.renderY + '%" title="' + p.code + ': ' + p.logs + ' logs"><span>' + p.code + '</span></div>';
    }).join('');
}

// ---------- Вспомогательные функции ----------
function formatNumber(num) {
    if (num >= 1000000) {
        return (num / 1000000).toFixed(1) + 'M';
    } else if (num >= 1000) {
        return (num / 1000).toFixed(1) + 'k';
    }
    return num.toString();
}

function showDefaultData() {
    const totalLogsEl = document.querySelector('.stats .stat:nth-child(1) .sval');
    const passwordsEl = document.querySelector('.stats .stat:nth-child(2) .sval');
    const cookiesEl = document.querySelector('.stats .stat:nth-child(3) .sval');
    const walletsEl = document.querySelector('.stats .stat:nth-child(4) .sval');
    if (totalLogsEl) { totalLogsEl.textContent = '0'; totalLogsEl.classList.add('loaded'); }
    if (passwordsEl) { passwordsEl.textContent = '0'; passwordsEl.classList.add('loaded'); }
    if (cookiesEl) { cookiesEl.textContent = '0'; cookiesEl.classList.add('loaded'); }
    if (walletsEl) { walletsEl.textContent = '0'; walletsEl.classList.add('loaded'); }

    const statsList = document.getElementById('stats-list');
    if (statsList) {
        const items = [
            { label: 'Total Logs', note: 'for all time', value: '0' },
            { label: 'Passwords', note: 'Total password in logs', value: '0' },
            { label: 'Cookies', note: 'Total cookies in logs', value: '0' },
            { label: 'Wallet Files', note: 'Total wallet files', value: '0' }
        ];
        statsList.innerHTML = items.map(function (s) {
            return '<article class="stats-row"><div class="stats-row-top"><span class="stats-icon"></span><strong>' + s.label + '</strong></div><b>' + s.value + '</b><small>' + s.note + '</small></article>';
        }).join('');
    }
    const countryTbody = document.getElementById('country-tbody');
    if (countryTbody) countryTbody.innerHTML = '<tr><td colspan="4" class="table-meta">No data</td></tr>';
    const mapDots = document.getElementById('map-dots');
    if (mapDots) mapDots.innerHTML = '';
}

// ---------- Показ уведомлений ----------
function showNotification(message, type = 'success') {
    // Создаем уведомление
    const notification = document.createElement('div');
    notification.style.cssText = `
        position: fixed;
        top: 20px;
        right: 20px;
        padding: 12px 20px;
        border-radius: 4px;
        color: white;
        font-weight: 500;
        z-index: 1000;
        transition: all 0.3s ease;
        ${type === 'error' ? 'background: #ff6b6b;' : 'background: #51cf66;'}
    `;
    notification.textContent = message;
    
    document.body.appendChild(notification);
    
    // Убираем через 3 секунды
    setTimeout(() => {
        notification.style.opacity = '0';
        notification.style.transform = 'translateX(100%)';
        setTimeout(() => {
            if (notification.parentNode) {
                notification.parentNode.removeChild(notification);
            }
        }, 300);
    }, 3000);
}

// ---------- Инициализация при загрузке страницы ----------
document.addEventListener('DOMContentLoaded', () => {
    setTimeout(() => {
        loadDashboardData();
    }, 100);

    // Новый фронт: пагинация и TOP FLOW
    const pageSizeEl = document.getElementById('country-page-size');
    if (pageSizeEl) {
        pageSizeEl.addEventListener('change', function () {
            dashboardCountryPageSize = parseInt(this.value, 10);
            dashboardCountryPage = 1;
            renderCountryTableNew();
        });
    }
    const topFlowBtn = document.getElementById('country-top-flow-btn');
    if (topFlowBtn) {
        topFlowBtn.addEventListener('click', function () {
            dashboardCountryPage = 1;
            loadDashboardData();
        });
    }

    // Ресайз карты
    const mapStage = document.getElementById('map-stage');
    if (mapStage && typeof ResizeObserver !== 'undefined') {
        new ResizeObserver(function () {
            if (dashboardCountries.length > 0) renderMap(dashboardCountries);
        }).observe(mapStage);
    }
});

window.refreshDashboard = loadDashboardData;
