// app.js - 777 Coffee Yönetim Paneli

// ===================== MOCK DATA =====================

const recentOrders = [
    { id: "1001", customer: "Ali Yılmaz", avatar: "AY", amount: "95.00", payment: "Kredi", status: "Onaylandı", date: "29.03.2026" },
    { id: "1002", customer: "Ayşe Kaya", avatar: "AK", amount: "50.00", payment: "Nakit", status: "Onaylandı", date: "29.03.2026" },
    { id: "1003", customer: "Mehmet Demir", avatar: "MD", amount: "45.00", payment: "Kredi", status: "Bekliyor", date: "29.03.2026" },
    { id: "1004", customer: "Fatma Çelik", avatar: "FÇ", amount: "65.00", payment: "Nakit", status: "Bekliyor", date: "28.03.2026" },
    { id: "1005", customer: "Emre Şahin", avatar: "EŞ", amount: "110.00", payment: "Kredi", status: "Onaylandı", date: "28.03.2026" },
    { id: "1006", customer: "Selin Arslan", avatar: "SA", amount: "75.00", payment: "Nakit", status: "İptal", date: "28.03.2026" },
    { id: "1007", customer: "Berk Tunç", avatar: "BT", amount: "130.00", payment: "Kredi", status: "Onaylandı", date: "27.03.2026" },
    { id: "1008", customer: "Neslihan Kurt", avatar: "NK", amount: "88.00", payment: "Nakit", status: "Bekliyor", date: "27.03.2026" },
];

const lowStockItems = [
    { name: "Caramel Frappuccino", category: "Soğuk İçecekler", currentStock: 60, minStock: 50, icon: "fa-glass-water" },
    { name: "Cheesecake", category: "Tatlılar", currentStock: 15, minStock: 20, icon: "fa-cake-candles", alert: true },
    { name: "Çikolatalı Kek", category: "Tatlılar", currentStock: 20, minStock: 25, icon: "fa-cookie", alert: true }
];

const products = [
    { name: "Espresso", category: "Sıcak İçecekler", price: "35.00", stock: 120, active: true },
    { name: "Latte", category: "Sıcak İçecekler", price: "45.00", stock: 95, active: true },
    { name: "Cappuccino", category: "Sıcak İçecekler", price: "45.00", stock: 80, active: true },
    { name: "Mocha", category: "Sıcak İçecekler", price: "50.00", stock: 70, active: true },
    { name: "Caramel Frappuccino", category: "Soğuk İçecekler", price: "60.00", stock: 60, active: true },
    { name: "Soğuk Brew", category: "Soğuk İçecekler", price: "55.00", stock: 45, active: true },
    { name: "Cheesecake", category: "Tatlılar", price: "75.00", stock: 15, active: true },
    { name: "Çikolatalı Kek", category: "Tatlılar", price: "55.00", stock: 20, active: true },
    { name: "Tiramisu", category: "Tatlılar", price: "85.00", stock: 30, active: true },
    { name: "Croissant", category: "Atıştırmalıklar", price: "40.00", stock: 50, active: true },
];

const customers = [
    { name: "Ali Yılmaz", avatar: "AY", email: "ali@email.com", phone: "0532 111 22 33", orders: 24, total: "1,850.00" },
    { name: "Ayşe Kaya", avatar: "AK", email: "ayse@email.com", phone: "0533 222 33 44", orders: 18, total: "1,240.00" },
    { name: "Mehmet Demir", avatar: "MD", email: "mehmet@email.com", phone: "0535 333 44 55", orders: 32, total: "2,100.00" },
    { name: "Fatma Çelik", avatar: "FÇ", email: "fatma@email.com", phone: "0536 444 55 66", orders: 12, total: "890.00" },
    { name: "Emre Şahin", avatar: "EŞ", email: "emre@email.com", phone: "0537 555 66 77", orders: 45, total: "3,200.00" },
    { name: "Selin Arslan", avatar: "SA", email: "selin@email.com", phone: "0538 666 77 88", orders: 8, total: "520.00" },
    { name: "Berk Tunç", avatar: "BT", email: "berk@email.com", phone: "0539 777 88 99", orders: 27, total: "2,050.00" },
    { name: "Neslihan Kurt", avatar: "NK", email: "neslihan@email.com", phone: "0541 888 99 00", orders: 15, total: "980.00" },
];

const employees = [
    { name: "Zeynep Arslan", avatar: "ZA", position: "Müdür", phone: "0532 100 11 22", salary: "18,000", shift: "08:00 - 17:00" },
    { name: "Burak Yıldız", avatar: "BY", position: "Baristacı", phone: "0533 200 22 33", salary: "12,000", shift: "09:00 - 18:00" },
    { name: "Cansu Özer", avatar: "CÖ", position: "Kasiyer", phone: "0534 300 33 44", salary: "11,000", shift: "10:00 - 19:00" },
    { name: "Hakan Polat", avatar: "HP", position: "Garson", phone: "0535 400 44 55", salary: "10,500", shift: "12:00 - 21:00" },
    { name: "Merve Aydın", avatar: "MA", position: "Baristacı", phone: "0536 500 55 66", salary: "12,000", shift: "07:00 - 16:00" },
];

const stockItems = [
    { name: "Caramel Frappuccino", category: "Soğuk İçecekler", current: 60, min: 50, status: "normal" },
    { name: "Cheesecake", category: "Tatlılar", current: 15, min: 20, status: "kritik" },
    { name: "Çikolatalı Kek", category: "Tatlılar", current: 20, min: 25, status: "düşük" },
    { name: "Espresso Çekirdeği", category: "Ham Madde", current: 8, min: 5, status: "normal" },
    { name: "Süt (litre)", category: "Ham Madde", current: 45, min: 30, status: "normal" },
    { name: "Şeker", category: "Ham Madde", current: 12, min: 10, status: "normal" },
    { name: "Croissant", category: "Atıştırmalıklar", current: 3, min: 10, status: "kritik" },
];

const suppliers = [
    { name: "Anadolu Kahve A.Ş.", contact: "Ahmet Koç", phone: "0212 500 11 22", email: "info@anadolukahve.com", lastOrder: "25.03.2026" },
    { name: "Tatlı Dünya Ltd.", contact: "Burcu Yıldız", phone: "0216 600 22 33", email: "siparis@tatlidunya.com", lastOrder: "22.03.2026" },
    { name: "Süt Çiftliği A.Ş.", contact: "Cengizhan Er", phone: "0312 700 33 44", email: "tedarik@sutciftligi.com", lastOrder: "28.03.2026" },
    { name: "Ambalaj Merkezi", contact: "Derya Kılıç", phone: "0232 800 44 55", email: "satis@ambalajmerkezi.com", lastOrder: "20.03.2026" },
];

// ===================== HELPERS =====================

function getStatusBadge(status) {
    const s = status.toLowerCase();
    if (s.includes('onayland')) return `<span class="status-badge onaylandi"><i class="fa-solid fa-check"></i> ${status}</span>`;
    if (s.includes('bekliyor')) return `<span class="status-badge bekliyor"><i class="fa-solid fa-clock"></i> ${status}</span>`;
    return `<span class="status-badge iptal"><i class="fa-solid fa-xmark"></i> ${status}</span>`;
}

function getStockBadge(status) {
    if (status === 'normal') return `<span class="status-badge onaylandi"><i class="fa-solid fa-check"></i> Normal</span>`;
    if (status === 'düşük') return `<span class="status-badge bekliyor"><i class="fa-solid fa-arrow-down"></i> Düşük</span>`;
    return `<span class="status-badge iptal"><i class="fa-solid fa-triangle-exclamation"></i> Kritik</span>`;
}

function makeAvatar(initials, color = '#5C3A21') {
    return `<div class="customer-avatar">${initials}</div>`;
}

// ===================== RENDER FUNCTIONS =====================

function renderOrders(targetId, orderList) {
    const body = document.querySelector(`#${targetId} tbody`);
    if (!body) return;
    body.innerHTML = orderList.map(o => `
        <tr>
            <td>#${o.id}</td>
            <td><div class="customer-cell">${makeAvatar(o.avatar)}<span>${o.customer}</span></div></td>
            <td>₺${o.amount}</td>
            <td>${o.payment}</td>
            <td>${getStatusBadge(o.status)}</td>
            <td><button class="icon-btn" style="width:32px;height:32px;font-size:14px;box-shadow:none;"><i class="fa-solid fa-ellipsis-vertical"></i></button></td>
        </tr>
    `).join('');
}

function renderLowStock() {
    const stockList = document.getElementById('stock-list');
    if (!stockList) return;
    stockList.innerHTML = lowStockItems.map(item => `
        <li class="stock-item">
            <div class="product-info">
                <div class="product-img"><i class="fa-solid ${item.icon}"></i></div>
                <div class="product-details">
                    <h4>${item.name}</h4>
                    <p>${item.category}</p>
                </div>
            </div>
            <div class="stock-status">
                <span class="stock-amount" style="color: var(${item.alert ? '--danger' : '--warning'})">${item.currentStock} Adet</span>
                <span class="stock-req">Min: ${item.minStock}</span>
            </div>
        </li>
    `).join('');
}

function renderProducts() {
    const body = document.getElementById('products-body');
    if (!body) return;
    body.innerHTML = products.map(p => `
        <tr>
            <td>${p.name}</td>
            <td>${p.category}</td>
            <td>₺${p.price}</td>
            <td>${p.stock}</td>
            <td><span class="status-badge onaylandi"><i class="fa-solid fa-check"></i> Aktif</span></td>
        </tr>
    `).join('');
}

function renderCustomers() {
    const body = document.getElementById('customers-body');
    if (!body) return;
    body.innerHTML = customers.map(c => `
        <tr>
            <td><div class="customer-cell">${makeAvatar(c.avatar)}<span>${c.name}</span></div></td>
            <td>${c.email}</td>
            <td>${c.phone}</td>
            <td>${c.orders} sipariş</td>
            <td>₺${c.total}</td>
        </tr>
    `).join('');
}

function renderEmployees() {
    const body = document.getElementById('employees-body');
    if (!body) return;
    body.innerHTML = employees.map(e => `
        <tr>
            <td><div class="customer-cell">${makeAvatar(e.avatar)}<span>${e.name}</span></div></td>
            <td>${e.position}</td>
            <td>${e.phone}</td>
            <td>₺${e.salary}</td>
            <td>${e.shift}</td>
        </tr>
    `).join('');
}

function renderStock() {
    const body = document.getElementById('stock-body');
    if (!body) return;
    body.innerHTML = stockItems.map(s => `
        <tr>
            <td>${s.name}</td>
            <td>${s.category}</td>
            <td>${s.current} adet</td>
            <td>${s.min} adet</td>
            <td>${getStockBadge(s.status)}</td>
        </tr>
    `).join('');
}

function renderSuppliers() {
    const body = document.getElementById('suppliers-body');
    if (!body) return;
    body.innerHTML = suppliers.map(s => `
        <tr>
            <td>${s.name}</td>
            <td>${s.contact}</td>
            <td>${s.phone}</td>
            <td>${s.email}</td>
            <td>${s.lastOrder}</td>
        </tr>
    `).join('');
}

// ===================== NAVIGATION =====================

function navigateTo(pageId) {
    // Hide all pages
    document.querySelectorAll('.page-content').forEach(p => p.style.display = 'none');

    // Show target page
    const target = document.getElementById('page-' + pageId);
    if (target) target.style.display = 'block';

    // Update active sidebar item
    document.querySelectorAll('.sidebar-nav li').forEach(li => {
        li.classList.toggle('active', li.dataset.page === pageId);
    });

    // Render page-specific data
    if (pageId === 'siparisler') renderOrders('orders-table-full', recentOrders);
    if (pageId === 'urunler') renderProducts();
    if (pageId === 'musteriler') renderCustomers();
    if (pageId === 'calisanlar') renderEmployees();
    if (pageId === 'stok') renderStock();
    if (pageId === 'tedarikciler') renderSuppliers();
}

// ===================== INIT =====================

document.addEventListener('DOMContentLoaded', () => {

    // Render dashboard data
    renderOrders('orders-table', recentOrders.slice(0, 5));
    renderLowStock();

    // Sidebar navigation - delegation on the nav element
    const sidebarNav = document.querySelector('.sidebar-nav ul');
    if (sidebarNav) {
        sidebarNav.addEventListener('click', (e) => {
            e.preventDefault();
            e.stopPropagation();
            const li = e.target.closest('li[data-page]');
            if (li) {
                const page = li.dataset.page;
                navigateTo(page);
            }
        });
    }


    // "Tümünü Gör" link in dashboard
    document.querySelectorAll('[data-goto]').forEach(link => {
        link.addEventListener('click', (e) => {
            e.preventDefault();
            navigateTo(link.dataset.goto);
        });
    });

    // Stat card click effect
    document.querySelectorAll('.clickable-card').forEach(card => {
        card.addEventListener('click', () => {
            card.style.transform = "scale(0.97)";
            setTimeout(() => { card.style.transform = "translateY(-4px)"; }, 100);
        });
    });

    // Order row click effect (dashboard)
    document.addEventListener('click', (e) => {
        const row = e.target.closest('.interactive-table tbody tr');
        if (row && !e.target.closest('.icon-btn')) {
            const originalBg = row.style.backgroundColor;
            row.style.backgroundColor = 'rgba(167, 139, 250, 0.2)';
            setTimeout(() => { row.style.backgroundColor = originalBg; }, 200);
        }

        // Stock item click
        const stockItem = e.target.closest('.interactive-list .stock-item');
        if (stockItem) {
            const originalBg = stockItem.style.backgroundColor;
            stockItem.style.backgroundColor = 'rgba(167, 139, 250, 0.15)';
            setTimeout(() => { stockItem.style.backgroundColor = originalBg; }, 200);
        }
    });

    // Filter on siparişler page
    const filterSelect = document.querySelector('.filter-select');
    if (filterSelect) {
        filterSelect.addEventListener('change', () => {
            const val = filterSelect.value;
            const filtered = val === 'Tüm Durumlar' ? recentOrders : recentOrders.filter(o => o.status === val);
            renderOrders('orders-table-full', filtered);
        });
    }
});
