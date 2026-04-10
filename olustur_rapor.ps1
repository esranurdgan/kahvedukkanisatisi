
# ============================================================
# 777 Coffee - Kahve Dükkanı Satış Yönetim Sistemi
# Proje Raporu - PowerShell COM Automation ile Word Belgesi
# ============================================================

$outputPath = "C:\Users\Esra\Desktop\kahvedükkanısatısı\Proje_Raporu_777Coffee.docx"

try {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $doc = $word.Documents.Add()
    $sel = $word.Selection

    # ===== YARDIMCI FONKSİYONLAR =====
    function AddHeading1($text) {
        $sel.Style = $doc.Styles["Heading 1"]
        $sel.TypeText($text)
        $sel.TypeParagraph()
    }
    function AddHeading2($text) {
        $sel.Style = $doc.Styles["Heading 2"]
        $sel.TypeText($text)
        $sel.TypeParagraph()
    }
    function AddHeading3($text) {
        $sel.Style = $doc.Styles["Heading 3"]
        $sel.TypeText($text)
        $sel.TypeParagraph()
    }
    function AddNormal($text) {
        $sel.Style = $doc.Styles["Normal"]
        $sel.TypeText($text)
        $sel.TypeParagraph()
    }
    function AddBold($text) {
        $sel.Style = $doc.Styles["Normal"]
        $sel.Font.Bold = $true
        $sel.TypeText($text)
        $sel.Font.Bold = $false
        $sel.TypeParagraph()
    }
    function AddPageBreak() {
        $sel.InsertBreak(7) # wdPageBreak
    }

    # ===== KAPAK SAYFASI =====
    $sel.ParagraphFormat.Alignment = 1 # wdAlignParagraphCenter
    $sel.Font.Size = 16
    $sel.Font.Bold = $true
    $sel.TypeText("T.C.")
    $sel.TypeParagraph()
    $sel.TypeParagraph()
    $sel.Font.Size = 14
    $sel.TypeText("BİLGİSAYAR MÜHENDİSLİĞİ BÖLÜMÜ")
    $sel.TypeParagraph()
    $sel.TypeText("VERİTABANI YÖNETİM SİSTEMLERİ DERSİ")
    $sel.TypeParagraph()
    $sel.TypeParagraph()
    $sel.Font.Size = 20
    $sel.TypeText("PROJE RAPORU")
    $sel.TypeParagraph()
    $sel.TypeParagraph()
    $sel.Font.Size = 22
    $sel.Font.Bold = $true
    $sel.TypeText("Kahve Dükkanı Satış Yönetim Sistemi")
    $sel.TypeParagraph()
    $sel.TypeText("(777 Coffee)")
    $sel.TypeParagraph()
    $sel.TypeParagraph()
    $sel.Font.Size = 12
    $sel.Font.Bold = $false
    $sel.TypeText("Hazırlayan: Esranur Doğan")
    $sel.TypeParagraph()
    $sel.TypeParagraph()
    $sel.TypeText("Tarih: Mart 2026")
    $sel.TypeParagraph()
    $sel.ParagraphFormat.Alignment = 0 # wdAlignParagraphLeft

    AddPageBreak

    # ===== İÇİNDEKİLER =====
    $sel.Font.Size = 12
    $sel.Font.Bold = $false
    AddHeading1 "İÇİNDEKİLER"
    AddNormal "1. PROJE ÖZETİ"
    AddNormal "2. SİSTEM ANALİZİ VE PROBLEM TANIMI"
    AddNormal "   2.1. Projenin Amacı ve Kapsamı"
    AddNormal "   2.2. Kullanıcı Gereksinimleri"
    AddNormal "   2.3. Sistem Sınırları"
    AddNormal "3. VERİTABANI TASARIMI"
    AddNormal "   3.1. Varlık-İlişki (ER) Diyagramı"
    AddNormal "   3.2. Normalizasyon"
    AddNormal "   3.3. İlişkisel Şema"
    AddNormal "4. VERİTABANI UYGULAMA (DDL - DML)"
    AddNormal "   4.1. Tablo Tanımlamaları (DDL)"
    AddNormal "   4.2. Örnek Veri Girişleri (DML)"
    AddNormal "5. VİEW'LAR (GÖRÜNÜMLER)"
    AddNormal "6. STORED PROCEDURE'LAR"
    AddNormal "7. TRİGGER'LAR"
    AddNormal "8. FONKSİYONLAR"
    AddNormal "9. GÜVENLİK - KULLANICI YETKİLENDİRME"
    AddNormal "10. SQL SORGU ÖRNEKLERİ"
    AddNormal "11. WEB ARAYÜZÜ"
    AddNormal "12. SONUÇ VE DEĞERLENDİRME"

    AddPageBreak

    # ===== BÖLÜM 1: PROJE ÖZETİ =====
    AddHeading1 "1. PROJE ÖZETİ"
    AddNormal "Bu proje, '777 Coffee' adlı kahve dükkanı işletmesinin satış, stok, müşteri ve personel yönetimini kapsayan kapsamlı bir Veritabanı Yönetim Sistemi (VBYS) tasarımı ve uygulamasını içermektedir."
    AddNormal ""
    AddNormal "Sistem; SQL Server üzerinde ilişkisel veritabanı tasarımı, DDL/DML komutları, view'lar, stored procedure'lar, trigger'lar, kullanıcı tanımlı fonksiyonlar ve güvenlik yetkilendirmelerini kapsamaktadır. Buna ek olarak; yöneticilere yönelik admin dashboard, müşterilere yönelik müşteri paneli ve birleşik giriş portalı içeren modern bir web arayüzü geliştirilmiştir."
    AddNormal ""
    AddNormal "Proje; veritabanı normalizasyonu (3NF), veri bütünlüğü kısıtlamaları, rol tabanlı erişim kontrolü ve gerçek zamanlı stok yönetimi ilkelerini esas almaktadır."

    AddPageBreak

    # ===== BÖLÜM 2: SİSTEM ANALİZİ =====
    AddHeading1 "2. SİSTEM ANALİZİ VE PROBLEM TANIMI"

    AddHeading2 "2.1. Projenin Amacı ve Kapsamı"
    AddNormal "777 Coffee işletmesi; günlük sipariş takibi, stok yönetimi, müşteri sadakat programı ve personel yönetimi süreçlerini manuel olarak yürütmektedir. Bu durum;"
    AddNormal "   • Veri tekrarına ve tutarsızlığa"
    AddNormal "   • Stok takibinin güçleşmesine"
    AddNormal "   • Müşteri bilgilerinin güvensiz saklanmasına"
    AddNormal "   • Raporlama süreçlerinin zorlaşmasına yol açmaktadır."
    AddNormal ""
    AddNormal "Bu projenin amacı; yukarıda belirtilen sorunları çözen, normalleştirilmiş ve güvenli bir veritabanı sistemi tasarlamak ve buna entegre bir web arayüzü geliştirmektir."

    AddHeading2 "2.2. Kullanıcı Gereksinimleri"
    AddNormal "Sistem iki farklı kullanıcı tipine hitap etmektedir:"
    AddNormal ""
    AddBold "Yönetici (Müdür) Gereksinimleri:"
    AddNormal "   • Tüm sipariş geçmişini görüntüleme ve yönetme"
    AddNormal "   • Müşteri bilgilerini (ad, soyad, e-posta, telefon) tam olarak görme"
    AddNormal "   • Stok durumunu izleme ve kritik stok uyarıları alma"
    AddNormal "   • Personel maaş ve rol bilgilerini yönetme"
    AddNormal "   • Tedarikçi bilgilerini görüntüleme"
    AddNormal "   • Günlük ciro ve satış raporlarına erişme"
    AddNormal ""
    AddBold "Müşteri Gereksinimleri:"
    AddNormal "   • Ürün menüsünü görüntüleme ve sipariş verme"
    AddNormal "   • Kendi sipariş geçmişini takip etme"
    AddNormal "   • Sadakat puanlarını görüntüleme"
    AddNormal "   • Profilini düzenleme"
    AddNormal "   • Yeni hesap oluşturma"

    AddHeading2 "2.3. Sistem Sınırları"
    AddNormal "   • Veritabanı: Microsoft SQL Server"
    AddNormal "   • Web Arayüzü: HTML5, CSS3 (Vanilla), JavaScript (ES6+)"
    AddNormal "   • Kullanıcı yönetimi: LocalStorage tabanlı (frontend demo)"
    AddNormal "   • Ödeme yöntemleri: Kredi Kartı, Nakit, EFT/Havale"

    AddPageBreak

    # ===== BÖLÜM 3: VERİTABANI TASARIMI =====
    AddHeading1 "3. VERİTABANI TASARIMI"

    AddHeading2 "3.1. Varlık-İlişki (ER) Diyagramı"
    AddNormal "Sistemde tanımlanan varlıklar ve aralarındaki ilişkiler aşağıda özetlenmiştir:"
    AddNormal ""
    AddNormal "Temel Varlıklar:"
    AddNormal "   • KATEGORİ (kategori_id, ad, ust_kategori_id)"
    AddNormal "   • ÜRÜN (urun_id, kategori_id, ad, aciklama, fiyat, stok_miktari, min_stok, aktif)"
    AddNormal "   • MÜŞTERİ (musteri_id, ad, soyad, telefon, email, kayit_tarihi, puan, durum)"
    AddNormal "   • ÇALIŞAN (calisan_id, ad, soyad, telefon, maas, rol, ise_baslama, aktif)"
    AddNormal "   • SİPARİŞ (siparis_id, musteri_id, calisan_id, siparis_tarihi, toplam_tutar, odeme_turu, durum, notlar)"
    AddNormal "   • SİPARİŞ_DETAY (detay_id, siparis_id, urun_id, miktar, birim_fiyat)"
    AddNormal "   • TEDARİKÇİ (tedarikci_id, sirket_adi, iletisim_adi, adres, telefon, email)"
    AddNormal "   • STOK_HAREKETİ (hareket_id, urun_id, tedarikci_id, miktar, tarih, hareket_turu, aciklama)"
    AddNormal "   • AUDIT_LOG (log_id, tablo_adi, islem, kullanici, tarih, eski_deger, yeni_deger)"
    AddNormal ""
    AddNormal "Temel İlişkiler:"
    AddNormal "   • KATEGORİ (1) — (N) ÜRÜN        : Bir kategoride birden fazla ürün bulunabilir"
    AddNormal "   • KATEGORİ (0..1) — (N) KATEGORİ : Öz-referanslı (hiyerarşik kategori)"
    AddNormal "   • MÜŞTERİ (1) — (N) SİPARİŞ      : Bir müşteri birden fazla sipariş verebilir"
    AddNormal "   • ÇALIŞAN (1) — (N) SİPARİŞ       : Bir çalışan birden fazla siparişi işler"
    AddNormal "   • SİPARİŞ (1) — (N) SİPARİŞ_DETAY: Bir sipariş birden fazla ürün içerebilir"
    AddNormal "   • ÜRÜN (1) — (N) SİPARİŞ_DETAY   : Bir ürün birden fazla sipariş detayında yer alır"
    AddNormal "   • TEDARİKÇİ (1) — (N) STOK_HAREKETİ: Bir tedarikçi birden fazla stok girişi yapabilir"

    AddHeading2 "3.2. Normalizasyon"
    AddNormal "Veritabanı, 3. Normal Form (3NF) standartlarına uygun olarak tasarlanmıştır:"
    AddNormal ""
    AddBold "1NF (Birinci Normal Form):"
    AddNormal "   • Her tabloda tekil anahtar (PRIMARY KEY) tanımlanmıştır."
    AddNormal "   • Tüm sütunlar atomik (bölünemez) değerler içermektedir."
    AddNormal "   • Tekrarlayan gruplar bulunmamaktadır."
    AddNormal ""
    AddBold "2NF (İkinci Normal Form):"
    AddNormal "   • SİPARİŞ_DETAY tablosu, birleşik anahtar yerine tekil IDENTITY anahtar kullanmaktadır."
    AddNormal "   • Her tablo, kendi anahtarına tam bağımlıdır; kısmi bağımlılıklar giderilmiştir."
    AddNormal ""
    AddBold "3NF (Üçüncü Normal Form):"
    AddNormal "   • Transitif bağımlılıklar giderilmiştir. Örneğin kategori bilgileri ÜRÜN tablosundan ayrılmıştır."
    AddNormal "   • STOK_HAREKETİ tablosu, stok değişimlerini ÜRÜN tablosundan bağımsız olarak loglamaktadır."

    AddHeading2 "3.3. İlişkisel Şema"
    AddNormal "Tüm tablolar ve foreign key ilişkileri aşağıdaki gibi özetlenmiştir:"
    AddNormal ""
    AddNormal "   kategori(kategori_id PK, ad, ust_kategori_id FK→kategori)"
    AddNormal "   urun(urun_id PK, kategori_id FK→kategori, ad, aciklama, fiyat, stok_miktari, min_stok, aktif)"
    AddNormal "   musteri(musteri_id PK, ad, soyad, telefon, email UNIQUE, kayit_tarihi, puan, durum)"
    AddNormal "   calisan(calisan_id PK, ad, soyad, telefon, maas, rol, ise_baslama, aktif)"
    AddNormal "   tedarikci(tedarikci_id PK, sirket_adi, iletisim_adi, adres, telefon, email UNIQUE)"
    AddNormal "   siparis(siparis_id PK, musteri_id FK→musteri, calisan_id FK→calisan, siparis_tarihi,"
    AddNormal "           toplam_tutar, odeme_turu, durum, notlar)"
    AddNormal "   siparis_detay(detay_id PK, siparis_id FK→siparis ON DELETE CASCADE,"
    AddNormal "                 urun_id FK→urun, miktar, birim_fiyat)"
    AddNormal "   stok_hareketi(hareket_id PK, urun_id FK→urun, tedarikci_id FK→tedarikci,"
    AddNormal "                 miktar, tarih, hareket_turu, aciklama)"
    AddNormal "   audit_log(log_id PK, tablo_adi, islem, kullanici, tarih, eski_deger, yeni_deger)"

    AddPageBreak

    # ===== BÖLÜM 4: DDL/DML =====
    AddHeading1 "4. VERİTABANI UYGULAMA (DDL - DML)"

    AddHeading2 "4.1. Tablo Tanımlamaları (DDL)"
    AddNormal "9 adet tablo SQL Server'da oluşturulmuştur. Her tabloda aşağıdaki kısıtlamalar uygulanmıştır:"
    AddNormal ""
    AddNormal "KATEGORİ tablosu:"
    AddNormal "   – kategori_id: INT IDENTITY PK"
    AddNormal "   – ad: NVARCHAR(100) NOT NULL UNIQUE"
    AddNormal "   – ust_kategori_id: Self-referencing FK (hiyerarşik kategori)"
    AddNormal "   Özel: Ana kategoriler (Sıcak İçecekler, Soğuk İçecekler, Tatlılar, Atıştırmalıklar) ve"
    AddNormal "   alt kategoriler (Espresso Bazlı, Çaylı İçecekler, Frappuccino, Pastalar) tanımlanmıştır."
    AddNormal ""
    AddNormal "MÜŞTERİ tablosu:"
    AddNormal "   – email UNIQUE kısıtı"
    AddNormal "   – durum CHECK kısıtı: 'Aktif' veya 'Pasif'"
    AddNormal "   – puan >= 0 CHECK kısıtı"
    AddNormal "   – kayit_tarihi DEFAULT GETDATE()"
    AddNormal ""
    AddNormal "ÇALIŞAN tablosu:"
    AddNormal "   – rol CHECK kısıtı: 'Barista', 'Kasiyer', 'Müdür', 'Mutfak'"
    AddNormal "   – maas > 0 CHECK kısıtı"
    AddNormal ""
    AddNormal "SİPARİŞ tablosu:"
    AddNormal "   – odeme_turu CHECK kısıtı: 'Kredi', 'Nakit', 'Havale'"
    AddNormal "   – durum CHECK kısıtı: 'Bekliyor', 'Onaylandi', 'Iptal'"
    AddNormal ""
    AddNormal "SİPARİŞ_DETAY tablosu:"
    AddNormal "   – siparis_id ON DELETE CASCADE (sipariş silinince detaylar da silinir)"
    AddNormal "   – miktar > 0 ve birim_fiyat >= 0 CHECK kısıtları"

    AddHeading2 "4.2. Örnek Veri Girişleri (DML)"
    AddNormal "INSERT komutlarıyla aşağıdaki örnek veriler eklenmiştir:"
    AddNormal ""
    AddNormal "Kategoriler: 8 adet (4 ana, 4 alt kategori)"
    AddNormal ""
    AddNormal "Ürünler (8 adet):"
    AddNormal "   Espresso (₺35), Cappuccino (₺45), Latte (₺50), Flat White (₺48),"
    AddNormal "   Caramel Frappuccino (₺65), Çikolatalı Kek (₺35), Cheesecake (₺45), Kruvasan (₺28)"
    AddNormal ""
    AddNormal "Çalışanlar (7 kişi):"
    AddNormal "   Esranur Doğan - Müdür (₺18.000)"
    AddNormal "   Nehir Eren, Sıla Songur, Rümeysa Ebrar - Barista (₺11.000-₺12.000)"
    AddNormal "   Emre Doğan, Emir Gölemen - Mutfak (₺11.000)"
    AddNormal "   Büşra Öztürk - Kasiyer (₺11.500)"
    AddNormal ""
    AddNormal "Müşteriler (8 kişi): Hatice Doğan, Fatmagül Altınzencir, İbrahim Yılmaz,"
    AddNormal "   Abdullah Güneş, Cansu Demir, Gökçe Soyal, Yiğit Vural, Umut Alper"
    AddNormal ""
    AddNormal "Tedarikçiler: Kahve Dünyası A.Ş. ve Anadolu Gıda Ltd."
    AddNormal ""
    AddNormal "Siparişler: 8 adet (toplam tutar ₺530.00)"

    AddPageBreak

    # ===== BÖLÜM 5: VIEW'LAR =====
    AddHeading1 "5. VIEW'LAR (GÖRÜNÜMLER)"
    AddNormal "5 adet view tanımlanmıştır:"
    AddNormal ""

    AddHeading2 "5.1. v_gunluk_satis"
    AddNormal "Amacı: Günlük satış raporlamak için kullanılır. Sadece 'Onaylandi' durumundaki siparişleri"
    AddNormal "         tarih bazında gruplar ve ödeme yöntemlerine göre kırılım sağlar."
    AddNormal "Döndürür: tarih, siparis_sayisi, gunluk_ciro, nakit, kredi, havale"
    AddNormal "Kullanım: Admin dashboard 'Son Siparişler' panelinde görüntülenir."
    AddNormal ""

    AddHeading2 "5.2. v_dusuk_stok"
    AddNormal "Amacı: Stok miktarı minimum stok seviyesinin altına düşen ürünleri listeler."
    AddNormal "Döndürür: urun_id, urun_adi, kategori, stok_miktari, min_stok, eksik_miktar, stok_durumu"
    AddNormal "stok_durumu hesaplaması:"
    AddNormal "   – stok_miktari = 0 → 'TÜKENDI'"
    AddNormal "   – stok_miktari < min_stok → 'KRİTİK'"
    AddNormal "   – Diğer → 'DÜŞÜK'"
    AddNormal "Kullanım: Admin dashboard 'Kritik Stoklar' uyarı kartında gösterilir."
    AddNormal ""

    AddHeading2 "5.3. v_musteri_ozet"
    AddNormal "Amacı: Müşteri bazında toplam sipariş sayısı, toplam harcama ve son sipariş tarihini listeler."
    AddNormal "Döndürür: musteri_id, tam_adi, email, puan, toplam_siparis, toplam_harcama, son_siparis"
    AddNormal "Kullanım: Admin panelinde 'Müşteri Listesi' ve 'Sadık Müşteriler' kartlarında kullanılır."
    AddNormal ""

    AddHeading2 "5.4. v_musteri_calisan (Güvenlik View'u)"
    AddNormal "Amacı: Çalışanlar telefon ve e-posta bilgilerini maskelenmiş şekilde görür."
    AddNormal "Maskeleme mantığı:"
    AddNormal "   – Telefon: İlk 3 + '****' + Son 3 karakter"
    AddNormal "   – E-posta: İlk 2 karakter + '***' + @domain"
    AddNormal ""

    AddHeading2 "5.5. v_musteri_mudur (Güvenlik View'u)"
    AddNormal "Amacı: Müdür tüm müşteri bilgilerini maskeleme olmadan görebilir."
    AddNormal "Döndürür: Tüm müşteri alanları (telefon ve e-posta dahil)"

    AddPageBreak

    # ===== BÖLÜM 6: STORED PROCEDURE'LAR =====
    AddHeading1 "6. STORED PROCEDURE'LAR"
    AddNormal "İki stored procedure tanımlanmıştır:"
    AddNormal ""

    AddHeading2 "6.1. sp_yeni_siparis"
    AddNormal "Parametreler: @musteri_id, @calisan_id, @odeme_turu, @siparis_id (OUTPUT)"
    AddNormal "İşlevi: Yeni bir sipariş kaydı oluşturur ve oluşturulan sipariş ID'sini OUTPUT parametresiyle döndürür."
    AddNormal "Özellik: Hata yönetimi için TRY-CATCH ve TRANSACTION kullanır. Hata durumunda ROLLBACK yapılır."
    AddNormal ""

    AddHeading2 "6.2. sp_siparis_tamamla"
    AddNormal "Parametreler: @siparis_id"
    AddNormal "İşlevi:"
    AddNormal "   1. Sipariş detaylarından toplam tutarı hesaplar"
    AddNormal "   2. Siparişin durumunu 'Onaylandi' günceller ve toplam_tutar alanını doldurur"
    AddNormal "   3. Müşterinin sadakat puanını artırır (Formül: FLOOR(toplam / 10))"
    AddNormal "Özellik: Her 10₺ harcama = 1 sadakat puanı. TRY-CATCH ile güvenli işlem."

    AddPageBreak

    # ===== BÖLÜM 7: TRIGGER'LAR =====
    AddHeading1 "7. TRİGGER'LAR"
    AddNormal "Üç trigger tanımlanmıştır:"
    AddNormal ""

    AddHeading2 "7.1. trg_stok_dusur"
    AddNormal "Tablo: siparis_detay | Olay: AFTER INSERT"
    AddNormal "İşlevi:"
    AddNormal "   1. Sipariş edilen miktarın stoktan fazla olup olmadığını kontrol eder."
    AddNormal "   2. Stok yetersizse RAISERROR ile hata fırlatır ve ROLLBACK yapar."
    AddNormal "   3. Stok yeterliyse ürün stoğunu düşürür ve stok_hareketi tablosuna 'Çıkış' kaydı ekler."
    AddNormal ""

    AddHeading2 "7.2. trg_puan_geri_al"
    AddNormal "Tablo: siparis | Olay: AFTER UPDATE"
    AddNormal "İşlevi: Onaylanmış bir sipariş 'Iptal' edilirse müşterinin puanı geri alınır."
    AddNormal "Güvenlik: Müşteri puanı 0'ın altına inmez (puan >= FLOOR(tutar/10) kontrolü)."
    AddNormal ""

    AddHeading2 "7.3. trg_calisan_audit"
    AddNormal "Tablo: calisan | Olay: AFTER UPDATE"
    AddNormal "İşlevi: Çalışanın maaşı veya rolü değiştiğinde eski ve yeni değerleri audit_log tablosuna kaydeder."
    AddNormal "Kayıt formatı: 'Maaş: [eski] | Rol: [eski]' → 'Maaş: [yeni] | Rol: [yeni]'"

    AddPageBreak

    # ===== BÖLÜM 8: FONKSİYONLAR =====
    AddHeading1 "8. FONKSİYONLAR (KULLANICI TANIMLI)"
    AddNormal "İki scalar-valued function tanımlanmıştır:"
    AddNormal ""

    AddHeading2 "8.1. fn_musteri_segment"
    AddNormal "Parametre: @musteri_id (INT)"
    AddNormal "Dönüş: NVARCHAR(20) — Müşteri segmenti"
    AddNormal "İşlevi: Müşterinin toplam onaylı harcamasına göre segment belirler:"
    AddNormal "   – ≥ ₺1.000  → 'Platin'"
    AddNormal "   – ≥ ₺500    → 'Altın'"
    AddNormal "   – ≥ ₺200    → 'Gümüş'"
    AddNormal "   – > ₺0      → 'Bronz'"
    AddNormal "   – ₺0        → 'Yeni'"
    AddNormal "Kullanım: SELECT dbo.fn_musteri_segment(1) ile çağrılır."
    AddNormal ""

    AddHeading2 "8.2. fn_urun_gelir"
    AddNormal "Parametreler: @urun_id, @baslangic (DATE), @bitis (DATE)"
    AddNormal "Dönüş: DECIMAL(10,2) — Belirtilen tarih aralığında ürünün toplam geliri"
    AddNormal "İşlevi: Verilen tarih aralığında bir ürünün onaylı siparişlerden elde ettiği toplam geliri hesaplar."
    AddNormal "Kullanım: SELECT dbo.fn_urun_gelir(3, '2026-01-01', '2026-03-31')"

    AddPageBreak

    # ===== BÖLÜM 9: GÜVENLİK =====
    AddHeading1 "9. GÜVENLİK - KULLANICI YETKİLENDİRME"
    AddNormal "Rol tabanlı erişim kontrolü (RBAC) uygulanmıştır:"
    AddNormal ""

    AddHeading2 "9.1. Müdür Kullanıcısı (mudur_user)"
    AddNormal "Şifre: Mudur#2024!"
    AddNormal "Yetkiler:"
    AddNormal "   GRANT SELECT, INSERT, UPDATE ON SCHEMA::dbo → Tüm tablolara erişim"
    AddNormal "   GRANT SELECT ON dbo.v_musteri_mudur → Müşteri bilgilerini maskelesiz görür"
    AddNormal ""

    AddHeading2 "9.2. Çalışan Kullanıcısı (calisan_user)"
    AddNormal "Şifre: Calisan#2024!"
    AddNormal "Yetkiler:"
    AddNormal "   GRANT SELECT ON urun, kategori → Ürün kataloğunu görebilir"
    AddNormal "   GRANT SELECT, INSERT ON siparis, siparis_detay → Sipariş oluşturabilir"
    AddNormal "   DENY SELECT ON musteri → Müşteri detaylarına erişemez"
    AddNormal "   GRANT SELECT ON v_musteri_calisan → Maskelenmiş müşteri bilgisi"
    AddNormal ""
    AddNormal "Güvenlik Özeti:"
    AddNormal "   Müşteri telefon ve e-posta bilgileri çalışanlardan gizlenmiştir."
    AddNormal "   Çalışanlar yalnızca sipariş işlemleri için gerekli tablolara erişebilir."
    AddNormal "   Maaş bilgileri yalnızca müdür tarafından görülebilir."

    AddPageBreak

    # ===== BÖLÜM 10: SQL SORGU ÖRNEKLERİ =====
    AddHeading1 "10. SQL SORGU ÖRNEKLERİ"
    AddNormal "Sistemde sık kullanılan önemli sorgular:"
    AddNormal ""
    AddNormal "1. En çok sipariş veren müşterileri listele:"
    AddNormal "   SELECT tam_adi, toplam_siparis, toplam_harcama"
    AddNormal "   FROM v_musteri_ozet"
    AddNormal "   ORDER BY toplam_siparis DESC;"
    AddNormal ""
    AddNormal "2. Kritik stoktaki ürünleri listele:"
    AddNormal "   SELECT urun_adi, stok_miktari, min_stok, stok_durumu"
    AddNormal "   FROM v_dusuk_stok"
    AddNormal "   ORDER BY eksik_miktar DESC;"
    AddNormal ""
    AddNormal "3. Müşteri segment sorgulama:"
    AddNormal "   SELECT musteri_id, CONCAT(ad,' ',soyad) AS musteri,"
    AddNormal "          dbo.fn_musteri_segment(musteri_id) AS segment"
    AddNormal "   FROM musteri;"
    AddNormal ""
    AddNormal "4. Yeni sipariş oluşturma (SP kullanımı):"
    AddNormal "   DECLARE @yeni_id INT;"
    AddNormal "   EXEC sp_yeni_siparis 1, 2, 'Kredi', @yeni_id OUTPUT;"
    AddNormal "   PRINT 'Oluşturulan Sipariş: ' + CAST(@yeni_id AS VARCHAR);"
    AddNormal ""
    AddNormal "5. Belirli dönemde ürün geliri:"
    AddNormal "   SELECT dbo.fn_urun_gelir(3, '2026-01-01', '2026-03-31') AS latte_geliri;"
    AddNormal ""
    AddNormal "6. Günlük satış özeti:"
    AddNormal "   SELECT tarih, siparis_sayisi, gunluk_ciro"
    AddNormal "   FROM v_gunluk_satis"
    AddNormal "   ORDER BY tarih DESC;"

    AddPageBreak

    # ===== BÖLÜM 11: WEB ARAYÜZÜ =====
    AddHeading1 "11. WEB ARAYÜZÜ"
    AddNormal "Projede SQL Server veritabanına entegre, modern bir web arayüzü geliştirilmiştir."
    AddNormal "Teknoloji: HTML5, CSS3 (Vanilla), JavaScript (ES6+), Google Fonts (Inter, Outfit), Tabler Icons"
    AddNormal ""

    AddHeading2 "11.1. Birleşik Giriş Portalı (giris.html)"
    AddNormal "Özellikler:"
    AddNormal "   • Rol seçim ekranı: Müşteri / Admin ayrımı"
    AddNormal "   • LocalStorage tabanlı kimlik doğrulama"
    AddNormal "   • Yeni müşteri kayıt formu"
    AddNormal "   • Hızlı giriş butonları (demo amaçlı)"
    AddNormal "   • Animasyonlu partikül arka plan, glassmorphism tasarım"
    AddNormal "Admin bilgileri: esranur.dogan@777coffee.com / admin123"
    AddNormal ""

    AddHeading2 "11.2. Admin Dashboard (index.html)"
    AddNormal "Bölümler:"
    AddNormal "   • Genel Bakış: Günlük ciro (₺3.850), sipariş sayısı (64), en çok satan ürün, kritik stok uyarısı"
    AddNormal "   • Satışlar & Siparişler: Tüm sipariş geçmişi tablosu"
    AddNormal "   • Müşteriler: v_musteri_ozet view'undan gelen müşteri listesi"
    AddNormal "   • Stok & Ürünler: Envanter durumu, kritik stok işaretleme"
    AddNormal "   • Personel: Aktif/pasif personel yönetimi"
    AddNormal "   • Tedarikçiler: Firma iletişim bilgileri ve sipariş geçmişi"
    AddNormal "   • Yeni Sipariş, Yeni Müşteri, Yeni Ürün modal pencereleri"
    AddNormal "   • Karanlık/Aydınlık tema gösterişi"
    AddNormal "   • Global arama fonksiyonu"
    AddNormal ""

    AddHeading2 "11.3. Müşteri Paneli (musteri-panel.html)"
    AddNormal "Bölümler:"
    AddNormal "   • Anasayfa: İstatistik kartları (toplam sipariş, puan, harcama) + son siparişler"
    AddNormal "   • Ürün Menüsü: 8 ürün kartı, sepete ekleme, sepet modal"
    AddNormal "   • Siparişlerim: Tüm sipariş geçmişi"
    AddNormal "   • Sadakat Puanları: Puan geçmişi, ilerleme çubuğu (100 puan = hediye kahve)"
    AddNormal "   • Profilim: Kişisel bilgi düzenleme, şifre değiştirme"
    AddNormal "Sadakat sistemi: Her 10₺ harcama = 1 puan (sp_siparis_tamamla ile entegre)"

    AddPageBreak

    # ===== BÖLÜM 12: SONUÇ =====
    AddHeading1 "12. SONUÇ VE DEĞERLENDİRME"
    AddNormal "Bu proje kapsamında 777 Coffee Kahve Dükkanı için eksiksiz bir Veritabanı Yönetim Sistemi tasarlanmış ve uygulanmıştır."
    AddNormal ""
    AddNormal "Gerçekleştirilen çalışmalar:"
    AddNormal "   ✓  9 adet normalleştirilmiş tablo tasarımı (3NF uyumu)"
    AddNormal "   ✓  Hiyerarşik kategori yapısı (self-referencing FK)"
    AddNormal "   ✓  5 adet view (raporlama ve güvenlik amaçlı)"
    AddNormal "   ✓  2 adet stored procedure (transactional işlemler)"
    AddNormal "   ✓  3 adet trigger (stok yönetimi, sadakat puanı, audit log)"
    AddNormal "   ✓  2 adet kullanıcı tanımlı fonksiyon (segment ve gelir hesabı)"
    AddNormal "   ✓  Rol tabanlı erişim kontrolü (müdür/çalışan ayrımı)"
    AddNormal "   ✓  Veri maskeleme (çalışanlardan müşteri bilgilerini gizleme)"
    AddNormal "   ✓  Modern web arayüzü (admin dashboard + müşteri paneli + giriş portalı)"
    AddNormal "   ✓  Sadakat puanı programı entegrasyonu"
    AddNormal ""
    AddNormal "Kullanılan SQL Server özellikleri:"
    AddNormal "   ✓  IDENTITY, CHECK, UNIQUE, FOREIGN KEY kısıtları"
    AddNormal "   ✓  NVARCHAR (Unicode desteği)"
    AddNormal "   ✓  TRY-CATCH ve TRANSACTION yönetimi"
    AddNormal "   ✓  RAISERROR hata yönetimi"
    AddNormal "   ✓  SCOPE_IDENTITY() kullanımı"
    AddNormal "   ✓  COALESCE, CONCAT, CHARINDEX, LEFT, RIGHT, SUBSTRING"
    AddNormal "   ✓  CASE ifadeleri"
    AddNormal "   ✓  ON DELETE CASCADE"
    AddNormal "   ✓  SYSTEM_USER (audit log için)"
    AddNormal ""
    AddNormal "Proje, gerçek bir işletmede kullanılabilecek düzeyde kapsamlı bir veritabanı sistemi ortaya koymaktadır. Gelecekte yapılabilecek geliştirmeler: stok otomatik sipariş sistemi, SMS/e-posta bildirim entegrasyonu, raporlama modülü (SSRS) ve mobil uygulama bağlantısı."

    AddPageBreak

    # ===== REFERANSLAR =====
    AddHeading1 "KAYNAKLAR"
    AddNormal "1. Microsoft SQL Server Documentation: https://docs.microsoft.com/sql"
    AddNormal "2. W3Schools SQL Tutorials: https://www.w3schools.com/sql/"
    AddNormal "3. Proje Dosyaları:"
    AddNormal "   – kahve_dukkani_final.sql (DDL + DML + View + SP + Trigger + Fonksiyon + Güvenlik)"
    AddNormal "   – dashboard/index.html (Admin Dashboard)"
    AddNormal "   – dashboard/musteri-panel.html (Müşteri Paneli)"
    AddNormal "   – dashboard/giris.html (Giriş Portalı)"
    AddNormal "   – ERDİYAGRAM.png (ER Diyagramı)"
    AddNormal "   – ilişkiselşema.pdf (İlişkisel Şema)"

    # ===== KAYDET =====
    $doc.SaveAs([ref]$outputPath)
    $doc.Close()
    $word.Quit()

    Write-Host "✅ Word belgesi başarıyla oluşturuldu: $outputPath"
} catch {
    Write-Error "❌ Hata: $_"
    try { $word.Quit() } catch {}
}
