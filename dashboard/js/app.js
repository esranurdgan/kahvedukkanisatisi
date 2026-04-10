 document.addEventListener('DOMContentLoaded', () => {
    // --- Supplier Management (Dynamic) ---
    const defaultSuppliers = [
        { name: 'Kahve Dünyası A.Ş.', contact: 'Ahmet Bey', phone: '212-123-4567', email: 'siparis@kahvedunyasi.com', status: 'Aktif' },
        { name: 'Anadolu Gıda Ltd.', contact: 'Veli Hanım', phone: '212-765-4321', email: 'tedarik@anadolugida.com', status: 'Aktif' }
    ];

    const getSuppliers = () => {
        const saved = localStorage.getItem('savedSuppliers');
        return saved ? JSON.parse(saved) : defaultSuppliers;
    };

    const renderSuppliers = () => {
        const suppliers = getSuppliers();
        const tbody = document.getElementById('tedarikci-listesi-body');
        const dropdown = document.getElementById('tedarikci-secim');
        const countDisplay = document.getElementById('total-suppliers-count');

        if (tbody) {
            tbody.innerHTML = '';
            suppliers.forEach(s => {
                const tr = document.createElement('tr');
                tr.innerHTML = `
                    <td><strong>${s.name}</strong></td>
                    <td>${s.contact}</td>
                    <td>${s.phone}</td>
                    <td>${s.email}</td>
                    <td><span class="status success">${s.status}</span></td>
                `;
                tbody.appendChild(tr);
            });
        }

        if (dropdown) {
            dropdown.innerHTML = '<option value="">Seçiniz...</option>';
            suppliers.forEach(s => {
                const opt = document.createElement('option');
                opt.value = s.name;
                opt.textContent = s.name;
                dropdown.appendChild(opt);
            });
        }

        if (countDisplay) {
            countDisplay.textContent = suppliers.length;
        }
    };

    // --- Initial Load of Local Storage Products ---
    const loadSavedProducts = () => {
        const saved = localStorage.getItem('addedProducts');
        // Initial products for demo if none saved
        if (!saved) {
             const demoProducts = [
                { id: 1, ad: 'Espresso', kategori: 'Espresso Bazlı', fiyat: '35.00', stok: 100 },
                { id: 2, ad: 'Cappuccino', kategori: 'Espresso Bazlı', fiyat: '45.00', stok: 100 },
                { id: 3, ad: 'Latte', kategori: 'Espresso Bazlı', fiyat: '50.00', stok: 100 },
                { id: 4, ad: 'Flat White', kategori: 'Espresso Bazlı', fiyat: '48.00', stok: 80 },
                { id: 5, ad: 'Caramel Frappuccino', kategori: 'Frappuccino', fiyat: '65.00', stok: 60 },
                { id: 6, ad: 'Çikolatalı Kek', kategori: 'Pastalar', fiyat: '35.00', stok: 3 },
                { id: 7, ad: 'Cheesecake', kategori: 'Pastalar', fiyat: '45.00', stok: 2 },
                { id: 8, ad: 'Kruvasan', kategori: 'Atıştırmalıklar', fiyat: '28.00', stok: 30 }
             ];
             localStorage.setItem('addedProducts', JSON.stringify(demoProducts));
        }

        const products = JSON.parse(localStorage.getItem('addedProducts') || '[]');
        const tbody = document.querySelector('#stok tbody');
        if (tbody) {
            tbody.innerHTML = '';
            products.forEach(p => {
                const newRow = document.createElement('tr');
                let statusHtml = '<span class="status success">Yeterli</span>';
                if (p.stok <= 5 && p.stok > 0) statusHtml = '<span class="status pending">Sınırda</span>';
                if (p.stok == 0) statusHtml = '<span style="color:var(--danger)"><i class="ti ti-alert-circle"></i> Kritik</span>';
                newRow.innerHTML = `
                    <td>${p.id}</td>
                    <td>${p.ad}</td>
                    <td>${p.kategori}</td>
                    <td>₺${p.fiyat}</td>
                    <td>${p.stok <= 5 ? `<strong>${p.stok}</strong>` : p.stok}</td>
                    <td>5</td>
                    <td>${statusHtml}</td>
                `;
                tbody.appendChild(newRow);
            });
        }
    };
    loadSavedProducts();

    const loadSavedSupplyOrders = () => {
        const saved = localStorage.getItem('addedSupplyOrders');
        if (saved) {
            const orders = JSON.parse(saved);
            const tbody = document.querySelector('#tedarik-siparisleri tbody');
            if (tbody) {
                tbody.innerHTML = ''; // Clear for refresh
                orders.forEach(o => {
                    const newRow = document.createElement('tr');
                    newRow.innerHTML = `
                        <td>${o.dateStr}</td>
                        <td><strong>${o.firma}</strong></td>
                        <td>${o.not}</td>
                        <td><span class="status success">İletildi</span></td>
                    `;
                    tbody.insertBefore(newRow, tbody.firstChild);
                });
            }
        }
    };
    loadSavedSupplyOrders();
    renderSuppliers(); // Render initially

    // --- Date Formatting ---
    const dateDisplay = document.getElementById('current-date');
    if (dateDisplay) {
        const options = { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' };
        dateDisplay.textContent = new Date().toLocaleDateString('tr-TR', options);
    }

    // --- Theme Toggling ---
    const themeToggleBtn = document.getElementById('theme-toggle');
    const prefersDark = window.matchMedia('(prefers-color-scheme: dark)').matches;
    
    // Check local storage or system preference
    const savedTheme = localStorage.getItem('theme');
    if (savedTheme === 'dark' || (!savedTheme && prefersDark)) {
        document.body.setAttribute('data-theme', 'dark');
        updateThemeIcon(true);
    }

    if (themeToggleBtn) {
        themeToggleBtn.addEventListener('click', () => {
            const isDark = document.body.getAttribute('data-theme') === 'dark';
            if (isDark) {
                document.body.removeAttribute('data-theme');
                localStorage.setItem('theme', 'light');
                updateThemeIcon(false);
            } else {
                document.body.setAttribute('data-theme', 'dark');
                localStorage.setItem('theme', 'dark');
                updateThemeIcon(true);
            }
        });
    }

    function updateThemeIcon(isDark) {
        if (!themeToggleBtn) return;
        const icon = themeToggleBtn.querySelector('i');
        if (isDark) {
            icon.classList.remove('ti-moon');
            icon.classList.add('ti-sun');
        } else {
            icon.classList.remove('ti-sun');
            icon.classList.add('ti-moon');
        }
    }
    // --- Global Search Logic ---
    const searchInput = document.getElementById('global-search');
    const searchSuggestions = document.getElementById('search-suggestions');
    
    // Detailed Mock Database representing tables
    const searchDB = [
        // Customers
        { title: 'Hatice Doğan', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Fatmagül Altınzencir', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'İbrahim Yılmaz', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Abdullah Güneş', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Cansu Demir', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Gökçe Soyal', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Yiğit Vural', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        { title: 'Umut Alper', subtitle: 'Müşteri', icon: 'ti-user', action: () => window.navigateTo('musteriler') },
        // Products
        { title: 'Espresso', subtitle: 'Espresso Bazlı (₺35.00)', icon: 'ti-coffee', action: () => window.navigateTo('stok') },
        { title: 'Cappuccino', subtitle: 'Espresso Bazlı (₺45.00)', icon: 'ti-coffee', action: () => window.navigateTo('stok') },
        { title: 'Latte', subtitle: 'Espresso Bazlı (₺50.00)', icon: 'ti-coffee', action: () => window.navigateTo('stok') },
        { title: 'Flat White', subtitle: 'Espresso Bazlı (₺48.00)', icon: 'ti-coffee', action: () => window.navigateTo('stok') },
        { title: 'Caramel Frappuccino', subtitle: 'Frappuccino (₺65.00)', icon: 'ti-cup', action: () => window.navigateTo('stok') },
        { title: 'Çikolatalı Kek', subtitle: 'Pastalar (₺35.00)', icon: 'ti-cookie', action: () => window.navigateTo('stok') },
        { title: 'Cheesecake', subtitle: 'Pastalar (₺45.00)', icon: 'ti-cookie', action: () => window.navigateTo('stok') },
        { title: 'Kruvasan', subtitle: 'Atıştırmalıklar (₺28.00)', icon: 'ti-cookie', action: () => window.navigateTo('stok') },
        // Orders
        { title: 'Sipariş #1042', subtitle: 'Hatice Doğan - Kredi', icon: 'ti-receipt', action: () => window.navigateTo('satislar') },
        { title: 'Sipariş #1043', subtitle: 'İbrahim Yılmaz - Kredi', icon: 'ti-receipt', action: () => window.navigateTo('satislar') },
        { title: 'Sipariş #1044', subtitle: 'Cansu Demir - Nakit', icon: 'ti-receipt', action: () => window.navigateTo('satislar') },
        { title: 'Sipariş #1045', subtitle: 'Umut Alper - Havale', icon: 'ti-receipt', action: () => window.navigateTo('satislar') },
        // Suppliers
        { title: 'Tedarikçiler', subtitle: 'Tedarikçi Yönetimi', icon: 'ti-truck', action: () => window.navigateTo('tedarikciler') },
        { title: 'Tedarikçi Ekle', subtitle: 'Yeni Firma Kaydı', icon: 'ti-plus', action: () => { window.navigateTo('tedarikciler'); document.getElementById('new-supplier-modal').classList.add('active'); } }
    ];

    if (searchInput && searchSuggestions) {
        searchInput.addEventListener('input', function() {
            const query = this.value.toLowerCase().trim();
            searchSuggestions.innerHTML = ''; // Clear old

            if (query.length === 0) {
                searchSuggestions.classList.remove('active');
                return;
            }

            const results = searchDB.filter(item => 
                item.title.toLowerCase().includes(query) || 
                item.subtitle.toLowerCase().includes(query)
            );

            if (results.length > 0) {
                searchSuggestions.classList.add('active');
                results.forEach(res => {
                    const itemDiv = document.createElement('div');
                    itemDiv.className = 'suggestion-item';
                    itemDiv.innerHTML = `
                        <div class="suggestion-icon"><i class="ti ${res.icon}"></i></div>
                        <div class="suggestion-content">
                            <div class="suggestion-title">${res.title}</div>
                            <div class="suggestion-subtitle">${res.subtitle}</div>
                        </div>
                    `;
                    itemDiv.addEventListener('click', () => {
                        res.action();
                        searchInput.value = '';
                        searchSuggestions.classList.remove('active');
                    });
                    searchSuggestions.appendChild(itemDiv);
                });
            } else {
                searchSuggestions.classList.add('active');
                searchSuggestions.innerHTML = `
                    <div class="suggestion-item" style="justify-content:center; color:var(--text-muted); cursor:default;">
                        <span class="suggestion-title">Sonuç bulunamadı</span>
                    </div>
                `;
            }
        });

        // Hide when clicking outside (search & notifications)
        document.addEventListener('click', (e) => {
            if (searchInput && searchSuggestions && !searchInput.contains(e.target) && !searchSuggestions.contains(e.target)) {
                searchSuggestions.classList.remove('active');
            }
            
            const notifBtn = document.getElementById('notification-btn');
            const notifDropdown = document.getElementById('notifications-dropdown');
            if (notifBtn && notifDropdown && !notifBtn.contains(e.target) && !notifDropdown.contains(e.target)) {
                notifDropdown.classList.remove('active');
            }
        });
    }

    // --- Mobile Sidebar Toggle ---
    const sidebar = document.querySelector('.sidebar');
    const sidebarToggleBtn = document.getElementById('sidebar-toggle');

    if (sidebarToggleBtn && sidebar) {
        sidebarToggleBtn.addEventListener('click', () => {
            sidebar.classList.toggle('active');
        });

        // Close sidebar when clicking outside on mobile
        document.addEventListener('click', (e) => {
            if (window.innerWidth <= 992) {
                if (!sidebar.contains(e.target) && !sidebarToggleBtn.contains(e.target)) {
                    sidebar.classList.remove('active');
                }
            }
        });
    }

    // --- Navigation Highlights ---
    window.navigateTo = function(targetId) {
        const navItems = document.querySelectorAll('.nav-item');
        navItems.forEach(nav => {
            nav.classList.remove('active');
            if (nav.getAttribute('data-target') === targetId) {
                nav.classList.add('active');
            }
        });

        // Hide all sections
        document.querySelectorAll('.content-section').forEach(section => {
            section.classList.remove('active');
        });
        
        // Show target
        const targetEl = document.getElementById(targetId);
        if (targetEl) {
            targetEl.classList.add('active');
        }

        // Close mobile sidebar on navigation
        if (window.innerWidth <= 992 && sidebar) {
            sidebar.classList.remove('active');
        }
    };

    const navItems = document.querySelectorAll('.nav-item');
    navItems.forEach(item => {
        item.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('data-target');
            if (targetId) {
                window.navigateTo(targetId);
            }
        });
    });

    // --- Simulate Stock Ordering ---
    const mockOrderBtns = document.querySelectorAll('.mock-order-btn');
    mockOrderBtns.forEach(btn => {
        btn.addEventListener('click', function() {
            const originalText = this.innerHTML;
            this.innerHTML = '<i class="ti ti-loader ti-spin"></i> İşleniyor...';
            this.style.pointerEvents = 'none';
            this.style.opacity = '0.8';

            setTimeout(() => {
                this.innerHTML = '<i class="ti ti-check"></i> Sipariş Verildi';
                this.style.background = 'var(--success)';
                this.style.color = '#fff';
                this.style.border = 'none';
                
                setTimeout(() => {
                    this.innerHTML = originalText;
                    this.style.background = '';
                    this.style.color = '';
                    this.style.border = '';
                    this.style.pointerEvents = 'auto';
                    this.style.opacity = '1';
                }, 2000);
            }, 1000);
        });
    });

    // --- New Customer Modal Logic ---
    const customerModal = document.getElementById('new-customer-modal');
    const btnCloseModal = document.getElementById('close-customer-modal');
    const btnCancelModal = document.getElementById('cancel-customer-modal');
    const customerForm = document.getElementById('new-customer-form');
    // Button that opens the modal
    const btnOpenCustomerModal = document.querySelector('#musteriler .btn-text');

    if (customerModal && btnOpenCustomerModal) {
        // Open
        btnOpenCustomerModal.addEventListener('click', () => {
            customerModal.classList.add('active');
            customerForm.reset(); // clear old inputs
        });

        // Close functions
        const closeModal = () => {
            customerModal.classList.remove('active');
        };

        btnCloseModal.addEventListener('click', closeModal);
        btnCancelModal.addEventListener('click', closeModal);

        // Close on clicking outside the modal content
        customerModal.addEventListener('click', (e) => {
            if (e.target === customerModal) {
                closeModal();
            }
        });

        // Submit Logic (Mocking DB insert)
        const saveCustomerBtn = document.getElementById('save-customer-btn');
        saveCustomerBtn.addEventListener('click', (e) => {
            e.preventDefault();
            
            // Validate basic elements natively
            if (!customerForm.checkValidity()) {
                customerForm.reportValidity();
                return;
            }

            const ad = document.getElementById('musteri-ad').value;
            const soyad = document.getElementById('musteri-soyad').value;
            const tel = document.getElementById('musteri-telefon').value;
            const email = document.getElementById('musteri-email').value;

            // Simulate DB Saving interaction and close
            const originalText = saveCustomerBtn.innerHTML;
            saveCustomerBtn.innerHTML = '<i class="ti ti-loader ti-spin"></i> Kaydediliyor...';
            saveCustomerBtn.style.pointerEvents = 'none';

            setTimeout(() => {
                saveCustomerBtn.innerHTML = '<i class="ti ti-check"></i> Eklendi';
                saveCustomerBtn.style.background = 'var(--success)';
                
                // Add to table mock logic locally so they see it appear immediately
                const tbody = document.querySelector('#musteriler tbody');
                if (tbody) {
                    const newRow = document.createElement('tr');
                    // Mock auto incrementing ID
                    const newId = tbody.children.length + 1;
                    newRow.innerHTML = `
                        <td>${newId}</td>
                        <td>${ad} ${soyad}</td>
                        <td>${email}</td>
                        <td><strong style="color:var(--brand-primary)">0</strong></td>
                        <td>0</td>
                        <td>₺0.00</td>
                    `;
                    tbody.insertBefore(newRow, tbody.firstChild);
                }
                
                setTimeout(() => {
                    closeModal();
                    saveCustomerBtn.innerHTML = originalText;
                    saveCustomerBtn.style.background = '';
                    saveCustomerBtn.style.pointerEvents = 'auto';
                }, 1000);
            }, 1000);
        });
    }

    // --- New Product Modal Logic ---
    const productModal = document.getElementById('new-product-modal');
    const btnCloseProductModal = document.getElementById('close-product-modal');
    const btnCancelProductModal = document.getElementById('cancel-product-modal');
    const productForm = document.getElementById('new-product-form');

    if (productModal) {
        const closeProductModal = () => {
            productModal.classList.remove('active');
        };

        if(btnCloseProductModal) btnCloseProductModal.addEventListener('click', closeProductModal);
        if(btnCancelProductModal) btnCancelProductModal.addEventListener('click', closeProductModal);

        productModal.addEventListener('click', (e) => {
            if (e.target === productModal) {
                closeProductModal();
            }
        });

        const saveProductBtn = document.getElementById('save-product-btn');
        if(saveProductBtn) {
            saveProductBtn.addEventListener('click', (e) => {
                e.preventDefault();
                
                if (!productForm.checkValidity()) {
                    productForm.reportValidity();
                    return;
                }

                const ad = document.getElementById('urun-ad').value;
                const kategori = document.getElementById('urun-kategori').value;
                const fiyat = parseFloat(document.getElementById('urun-fiyat').value).toFixed(2);
                const stok = parseInt(document.getElementById('urun-stok').value);

                const originalText = saveProductBtn.innerHTML;
                saveProductBtn.innerHTML = '<i class="ti ti-loader ti-spin"></i> Ekleniyor...';
                saveProductBtn.style.pointerEvents = 'none';

                setTimeout(() => {
                    saveProductBtn.innerHTML = '<i class="ti ti-check"></i> Eklendi';
                    saveProductBtn.style.background = 'var(--success)';
                    
                    const tbody = document.querySelector('#stok tbody');
                    if (tbody) {
                        const newId = tbody.children.length + 1;
                        let statusHtml = '<span class="status success">Yeterli</span>';
                        if(stok <= 5 && stok > 0) statusHtml = '<span class="status pending">Sınırda</span>';
                        if(stok == 0) statusHtml = '<span style="color:var(--danger)"><i class="ti ti-alert-circle"></i> Kritik</span>';

                        const newRow = document.createElement('tr');
                        newRow.innerHTML = `
                            <td>${newId}</td>
                            <td>${ad}</td>
                            <td>${kategori}</td>
                            <td>₺${fiyat}</td>
                            <td>${stok <= 5 ? `<strong>${stok}</strong>` : stok}</td>
                            <td>5</td>
                            <td>${statusHtml}</td>
                        `;
                        tbody.appendChild(newRow);

                        // Save to localStorage
                        const savedData = localStorage.getItem('addedProducts');
                        const productsArr = savedData ? JSON.parse(savedData) : [];
                        productsArr.push({ id: newId, ad: ad, kategori: kategori, fiyat: fiyat, stok: stok });
                        localStorage.setItem('addedProducts', JSON.stringify(productsArr));
                    }
                    
                    setTimeout(() => {
                        closeProductModal();
                        saveProductBtn.innerHTML = originalText;
                        saveProductBtn.style.background = '';
                        saveProductBtn.style.pointerEvents = 'auto';
                        productForm.reset();
                    }, 1000);
                }, 1000);
            });
        }
    }

    // --- New Customer Order Modal Logic ---
    const customerOrderModal = document.getElementById('new-customer-order-modal');
    if (customerOrderModal) {
        const closeCustomerOrderModal = () => customerOrderModal.classList.remove('active');
        
        document.getElementById('close-customer-order-modal')?.addEventListener('click', closeCustomerOrderModal);
        document.getElementById('cancel-customer-order-modal')?.addEventListener('click', closeCustomerOrderModal);
        
        customerOrderModal.addEventListener('click', (e) => {
            if (e.target === customerOrderModal) closeCustomerOrderModal();
        });

        const saveCustomerOrderBtn = document.getElementById('save-customer-order-btn');
        const customerOrderForm = document.getElementById('new-customer-order-form');
        
        if (saveCustomerOrderBtn) {
            saveCustomerOrderBtn.addEventListener('click', (e) => {
                e.preventDefault();
                if (!customerOrderForm.checkValidity()) {
                    customerOrderForm.reportValidity();
                    return;
                }

                const originalText = saveCustomerOrderBtn.innerHTML;
                saveCustomerOrderBtn.innerHTML = '<i class="ti ti-loader ti-spin"></i> İşleniyor...';
                saveCustomerOrderBtn.style.pointerEvents = 'none';

                setTimeout(() => {
                    saveCustomerOrderBtn.innerHTML = '<i class="ti ti-check"></i> Sipariş Alındı';
                    saveCustomerOrderBtn.style.background = 'var(--success)';
                    
                    const tbody = document.querySelector('#son-siparisler-tablosu tbody');
                    if (tbody) {
                        const musteri = document.getElementById('siparis-musteri').value || 'Genel Müşteri';
                        const odemeTxt = document.getElementById('siparis-odeme').options[document.getElementById('siparis-odeme').selectedIndex].text;
                        const urunSelect = document.getElementById('siparis-urun');
                        const urunTxt = urunSelect.options[urunSelect.selectedIndex].text;
                        
                        const fiyatMatch = urunTxt.match(/₺([\d.]+)/);
                        const fiyat = fiyatMatch ? fiyatMatch[1] : "0.00";
                        
                        const newId = tbody.children.length + 1042;
                        const newRow = document.createElement('tr');
                        
                        let tagClass = 'cash';
                        if (odemeTxt.includes('Kredi')) tagClass = 'credit';
                        if (odemeTxt.includes('Havale')) tagClass = 'transfer';

                        newRow.innerHTML = `
                            <td><strong>#${newId}</strong></td>
                            <td>${musteri}</td>
                            <td>Siz</td>
                            <td>₺${fiyat}</td>
                            <td><span class="tag ${tagClass}">${odemeTxt.split(' ')[0]}</span></td>
                            <td><span class="status pending">Hazırlanıyor</span></td>
                        `;
                        tbody.insertBefore(newRow, tbody.firstChild);
                    }

                    setTimeout(() => {
                        closeCustomerOrderModal();
                        saveCustomerOrderBtn.innerHTML = originalText;
                        saveCustomerOrderBtn.style.background = '';
                        saveCustomerOrderBtn.style.pointerEvents = 'auto';
                        customerOrderForm.reset();
                    }, 1000);
                }, 1000);
            });
        }
    }

    // --- Dynamic Supplier Management ---
    const supplierModal = document.getElementById('new-supplier-modal');
    const closeSupplierModal = () => supplierModal.classList.remove('active');
    
    document.getElementById('close-new-supplier-modal')?.addEventListener('click', closeSupplierModal);
    document.getElementById('cancel-new-supplier-modal')?.addEventListener('click', closeSupplierModal);
    
    document.getElementById('save-new-supplier-btn')?.addEventListener('click', (e) => {
        const form = document.getElementById('new-supplier-form');
        if (!form.checkValidity()) { form.reportValidity(); return; }

        const newSupplier = {
            name: document.getElementById('new-supplier-name').value,
            contact: document.getElementById('new-supplier-contact').value,
            phone: document.getElementById('new-supplier-phone').value,
            email: document.getElementById('new-supplier-email').value,
            status: 'Aktif'
        };

        const suppliers = getSuppliers();
        suppliers.push(newSupplier);
        localStorage.setItem('savedSuppliers', JSON.stringify(suppliers));
        
        renderSuppliers();
        closeSupplierModal();
        form.reset();
    });

    // --- New Supplier Order Logic ---
    const supplyOrderModal = document.getElementById('new-supply-order-modal');
    if (supplyOrderModal) {
        const closeSupplyOrderModal = () => supplyOrderModal.classList.remove('active');
        
        document.getElementById('close-supply-order-modal')?.addEventListener('click', closeSupplyOrderModal);
        document.getElementById('cancel-supply-order-modal')?.addEventListener('click', closeSupplyOrderModal);
        
        const saveSupplyOrderBtn = document.getElementById('save-supply-order-btn');
        const supplyOrderForm = document.getElementById('new-supply-order-form');

        // Auto Fill Low Stock Logic
        document.getElementById('auto-fill-low-stock')?.addEventListener('click', () => {
            const products = JSON.parse(localStorage.getItem('addedProducts') || '[]');
            const lowStockItems = products.filter(p => p.stok <= 5);
            
            if (lowStockItems.length > 0) {
                const note = lowStockItems.map(p => `${p.ad} (Mevcut: ${p.stok})`).join(', ') + ' stoğu bitmek üzere, acil tedarik edilmesi gerekiyor.';
                document.getElementById('tedarik-siparis-notu').value = note;
            } else {
                alert('Şu an düşük stoklu ürün bulunmamaktadır.');
            }
        });
        
        if (saveSupplyOrderBtn) {
            saveSupplyOrderBtn.addEventListener('click', (e) => {
                e.preventDefault();
                if (!supplyOrderForm.checkValidity()) {
                    supplyOrderForm.reportValidity();
                    return;
                }

                const originalText = saveSupplyOrderBtn.innerHTML;
                saveSupplyOrderBtn.innerHTML = '<i class="ti ti-loader ti-spin"></i> Gönderiliyor...';
                saveSupplyOrderBtn.style.pointerEvents = 'none';

                setTimeout(() => {
                    saveSupplyOrderBtn.innerHTML = '<i class="ti ti-check"></i> Talep İletildi';
                    saveSupplyOrderBtn.style.background = 'var(--success)';
                    
                    const firma = document.getElementById('tedarikci-secim').value;
                    const not = document.getElementById('tedarik-siparis-notu').value;
                    const dateStr = new Date().toLocaleDateString('tr-TR');

                    // Save to localStorage
                    const savedData = localStorage.getItem('addedSupplyOrders');
                    const ordersArr = savedData ? JSON.parse(savedData) : [];
                    ordersArr.push({ dateStr: dateStr, firma: firma, not: not });
                    localStorage.setItem('addedSupplyOrders', JSON.stringify(ordersArr));
                    
                    loadSavedSupplyOrders();

                    setTimeout(() => {
                        closeSupplyOrderModal();
                        saveSupplyOrderBtn.innerHTML = originalText;
                        saveSupplyOrderBtn.style.background = '';
                        saveSupplyOrderBtn.style.pointerEvents = 'auto';
                        supplyOrderForm.reset();
                    }, 1000);
                }, 1000);
            });
        }
    }
});
