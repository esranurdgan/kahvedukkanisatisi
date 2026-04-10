-- ============================================
-- KAHVE DUKKANI SATIS YONETIM SISTEMI
-- TAM SQL SERVER SCRIPTI
-- ============================================

USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = N'kahve_dukkani')
BEGIN
  ALTER DATABASE kahve_dukkani SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
  DROP DATABASE kahve_dukkani;
END
GO

CREATE DATABASE kahve_dukkani;
GO

USE kahve_dukkani;
GO

-- ============================================
-- DDL - TABLO OLUSTURMA
-- ============================================

CREATE TABLE kategori (
  kategori_id      INT IDENTITY(1,1) PRIMARY KEY,
  ad               NVARCHAR(100) NOT NULL UNIQUE,
  ust_kategori_id  INT NULL,
  FOREIGN KEY (ust_kategori_id) REFERENCES kategori(kategori_id)
);
GO

CREATE TABLE musteri (
  musteri_id    INT IDENTITY(1,1) PRIMARY KEY,
  ad            NVARCHAR(100) NOT NULL,
  soyad         NVARCHAR(100) NOT NULL,
  telefon       NVARCHAR(20)  NULL,
  email         NVARCHAR(150) NOT NULL UNIQUE,
  kayit_tarihi  DATE          NOT NULL DEFAULT CAST(GETDATE() AS DATE),
  puan          INT           NOT NULL DEFAULT 0,
  durum         NVARCHAR(20)  NOT NULL DEFAULT N'Aktif',
  CONSTRAINT chk_musteri_durum CHECK (durum IN (N'Aktif', N'Pasif')),
  CONSTRAINT chk_puan          CHECK (puan >= 0)
);
GO

CREATE TABLE calisan (
  calisan_id    INT IDENTITY(1,1) PRIMARY KEY,
  ad            NVARCHAR(100)  NOT NULL,
  soyad         NVARCHAR(100)  NOT NULL,
  telefon       NVARCHAR(20)   NULL,
  maas          DECIMAL(10,2)  NOT NULL,
  rol           NVARCHAR(50)   NOT NULL,
  ise_baslama   DATE           NOT NULL,
  aktif         BIT            NOT NULL DEFAULT 1,
  CONSTRAINT chk_calisan_rol CHECK (rol IN (N'Barista', N'Kasiyer', N'Mudur', N'Mutfak')),
  CONSTRAINT chk_maas        CHECK (maas > 0)
);
GO

CREATE TABLE urun (
  urun_id       INT IDENTITY(1,1) PRIMARY KEY,
  kategori_id   INT            NOT NULL,
  ad            NVARCHAR(200)  NOT NULL,
  aciklama      NVARCHAR(MAX)  NULL,
  fiyat         DECIMAL(10,2)  NOT NULL,
  stok_miktari  INT            NOT NULL DEFAULT 0,
  min_stok      INT            NOT NULL DEFAULT 0,
  aktif         BIT            NOT NULL DEFAULT 1,
  FOREIGN KEY (kategori_id) REFERENCES kategori(kategori_id),
  CONSTRAINT chk_fiyat CHECK (fiyat >= 0),
  CONSTRAINT chk_stok  CHECK (stok_miktari >= 0)
);
GO

CREATE TABLE tedarikci (
  tedarikci_id  INT IDENTITY(1,1) PRIMARY KEY,
  sirket_adi    NVARCHAR(200) NOT NULL,
  iletisim_adi  NVARCHAR(150) NULL,
  adres         NVARCHAR(MAX) NULL,
  telefon       NVARCHAR(20)  NULL,
  email         NVARCHAR(150) NULL UNIQUE
);
GO

CREATE TABLE siparis (
  siparis_id      INT IDENTITY(1,1) PRIMARY KEY,
  musteri_id      INT            NOT NULL,
  calisan_id      INT            NULL,
  siparis_tarihi  DATETIME       NOT NULL DEFAULT GETDATE(),
  toplam_tutar    DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
  odeme_turu      NVARCHAR(30)   NOT NULL,
  durum           NVARCHAR(30)   NOT NULL DEFAULT N'Bekliyor',
  notlar          NVARCHAR(MAX)  NULL,
  FOREIGN KEY (musteri_id) REFERENCES musteri(musteri_id),
  FOREIGN KEY (calisan_id) REFERENCES calisan(calisan_id),
  CONSTRAINT chk_odeme         CHECK (odeme_turu IN (N'Kredi', N'Nakit', N'Havale')),
  CONSTRAINT chk_siparis_durum CHECK (durum IN (N'Bekliyor', N'Onaylandi', N'Iptal'))
);
GO

CREATE TABLE siparis_detay (
  detay_id      INT IDENTITY(1,1) PRIMARY KEY,
  siparis_id    INT            NOT NULL,
  urun_id       INT            NOT NULL,
  miktar        INT            NOT NULL,
  birim_fiyat   DECIMAL(10,2)  NOT NULL,
  FOREIGN KEY (siparis_id) REFERENCES siparis(siparis_id) ON DELETE CASCADE,
  FOREIGN KEY (urun_id)    REFERENCES urun(urun_id),
  CONSTRAINT chk_miktar      CHECK (miktar > 0),
  CONSTRAINT chk_birim_fiyat CHECK (birim_fiyat >= 0)
);
GO

CREATE TABLE stok_hareketi (
  hareket_id    INT IDENTITY(1,1) PRIMARY KEY,
  urun_id       INT            NOT NULL,
  tedarikci_id  INT            NULL,
  miktar        INT            NOT NULL,
  tarih         DATETIME       NOT NULL DEFAULT GETDATE(),
  hareket_turu  NVARCHAR(30)   NOT NULL,
  aciklama      NVARCHAR(MAX)  NULL,
  FOREIGN KEY (urun_id)      REFERENCES urun(urun_id),
  FOREIGN KEY (tedarikci_id) REFERENCES tedarikci(tedarikci_id),
  CONSTRAINT chk_hareket_turu CHECK (hareket_turu IN (N'Giris', N'Cikis', N'Iade'))
);
GO

CREATE TABLE audit_log (
  log_id      INT IDENTITY(1,1) PRIMARY KEY,
  tablo_adi   NVARCHAR(50),
  islem       NVARCHAR(20),
  kullanici   NVARCHAR(100) DEFAULT SYSTEM_USER,
  tarih       DATETIME      DEFAULT GETDATE(),
  eski_deger  NVARCHAR(MAX),
  yeni_deger  NVARCHAR(MAX)
);
GO

-- ============================================
-- DML - ORNEK VERI EKLEME
-- ============================================

INSERT INTO kategori (ad) VALUES
  (N'Sicak Icecekler'),
  (N'Soguk Icecekler'),
  (N'Tatlilar'),
  (N'Atistirmaliklar');

INSERT INTO kategori (ad, ust_kategori_id) VALUES
  (N'Espresso Bazli', 1),
  (N'Cayli Icecekler', 1),
  (N'Frappuccino', 2),
  (N'Pastalar', 3);
GO

INSERT INTO urun (kategori_id, ad, fiyat, stok_miktari, min_stok) VALUES
  (5, N'Espresso',            35.00, 100, 10),
  (5, N'Cappuccino',          45.00, 100, 10),
  (5, N'Latte',               50.00, 100, 10),
  (5, N'Flat White',          48.00,  80, 10),
  (7, N'Caramel Frappuccino', 65.00,  60,  5),
  (8, N'Cikolatali Kek',      35.00,  20,  5),
  (8, N'Cheesecake',          45.00,  15,  5),
  (4, N'Kruvasan',            28.00,  30,  5);
GO

-- Calisanlar
INSERT INTO calisan (ad, soyad, telefon, maas, rol, ise_baslama) VALUES
  (N'Esranur', N'Dogan',       N'5551112233', 18000.00, N'Mudur',   '2022-01-15'),
  (N'Nehir',   N'Eren',        N'5554445566', 12000.00, N'Barista', '2023-03-01'),
  (N'Sila',    N'Songur',      N'5557778899', 11000.00, N'Barista', '2023-06-15'),
  (N'Rumeysa', N'Ebrar',       N'5550001122', 12500.00, N'Barista', '2022-09-01'),
  (N'Emre',    N'Dogan',       N'5553334455', 11000.00, N'Mutfak',  '2023-01-10'),
  (N'Emir',    N'Golemen',     N'5556667788', 11000.00, N'Mutfak',  '2023-02-15'),
  (N'Busra',   N'Ozturk',      N'5559990011', 11500.00, N'Kasiyer', '2023-04-01');
GO

-- Musteriler
INSERT INTO musteri (ad, soyad, telefon, email) VALUES
  (N'Hatice',  N'Dogan',       N'5551234567', N'hatice.dogan@email.com'),
  (N'Fatmagul',N'Altinzencir', N'5559876543', N'fatmagul.altinzencir@email.com'),
  (N'Ibrahim', N'Yilmaz',      N'5554567890', N'ibrahim.yilmaz@email.com'),
  (N'Abdullah',N'Gunes',       N'5552345678', N'abdullah.gunes@email.com'),
  (N'Cansu',   N'Demir',       N'5558765432', N'cansu.demir@email.com'),
  (N'Gokce',   N'Soyal',       N'5553456789', N'gokce.soyal@email.com'),
  (N'Yigit',   N'Vural',       N'5557654321', N'yigit.vural@email.com'),
  (N'Umut',    N'Alper',       N'5556543210', N'umut.alper@email.com');
GO

-- Tedarikciler
INSERT INTO tedarikci (sirket_adi, iletisim_adi, telefon, email) VALUES
  (N'Kahve Dunyasi A.S.', N'Ahmet Bey',  N'2121234567', N'siparis@kahvedunyasi.com'),
  (N'Anadolu Gida Ltd.',  N'Veli Hanim', N'2127654321', N'tedarik@anadolugida.com');
GO

-- Siparisler
INSERT INTO siparis (musteri_id, calisan_id, odeme_turu, durum, toplam_tutar) VALUES
  (1, 2, N'Kredi', N'Onaylandi',  95.00),
  (2, 3, N'Nakit', N'Onaylandi',  50.00),
  (3, 2, N'Kredi', N'Onaylandi', 110.00),
  (4, 4, N'Kredi', N'Onaylandi',  45.00),
  (5, 3, N'Nakit', N'Onaylandi',  65.00),
  (6, 2, N'Havale',N'Onaylandi',  80.00),
  (7, 3, N'Nakit', N'Onaylandi',  35.00),
  (8, 4, N'Kredi', N'Bekliyor',   50.00);
GO

-- Siparis Detaylari
INSERT INTO siparis_detay (siparis_id, urun_id, miktar, birim_fiyat) VALUES
  (1, 3, 1, 50.00), (1, 6, 1, 35.00),
  (2, 3, 1, 50.00),
  (3, 5, 1, 65.00), (3, 7, 1, 45.00),
  (4, 2, 1, 45.00),
  (5, 5, 1, 65.00),
  (6, 3, 1, 50.00), (6, 8, 1, 28.00),
  (7, 1, 1, 35.00),
  (8, 3, 1, 50.00);
GO

-- Stok Hareketleri
INSERT INTO stok_hareketi (urun_id, tedarikci_id, miktar, hareket_turu, aciklama) VALUES
  (1, 1, 200, N'Giris', N'Ilk stok girisi - Espresso'),
  (2, 1, 200, N'Giris', N'Ilk stok girisi - Cappuccino'),
  (3, 1, 200, N'Giris', N'Ilk stok girisi - Latte'),
  (6, 2,  50, N'Giris', N'Ilk stok girisi - Cikolatali Kek'),
  (7, 2,  30, N'Giris', N'Ilk stok girisi - Cheesecake');
GO

-- ============================================
-- VIEW TANIMLARI
-- ============================================

CREATE VIEW v_gunluk_satis AS
SELECT
  CAST(siparis_tarihi AS DATE)  AS tarih,
  COUNT(siparis_id)             AS siparis_sayisi,
  SUM(toplam_tutar)             AS gunluk_ciro,
  SUM(CASE WHEN odeme_turu = N'Nakit'  THEN toplam_tutar ELSE 0 END) AS nakit,
  SUM(CASE WHEN odeme_turu = N'Kredi'  THEN toplam_tutar ELSE 0 END) AS kredi,
  SUM(CASE WHEN odeme_turu = N'Havale' THEN toplam_tutar ELSE 0 END) AS havale
FROM siparis
WHERE durum = N'Onaylandi'
GROUP BY CAST(siparis_tarihi AS DATE);
GO

CREATE VIEW v_dusuk_stok AS
SELECT
  u.urun_id,
  u.ad                              AS urun_adi,
  k.ad                              AS kategori,
  u.stok_miktari,
  u.min_stok,
  (u.min_stok - u.stok_miktari)    AS eksik_miktar,
  CASE
    WHEN u.stok_miktari = 0          THEN N'TUKENDI'
    WHEN u.stok_miktari < u.min_stok THEN N'KRITIK'
    ELSE N'DUSUK'
  END AS stok_durumu
FROM urun u
JOIN kategori k ON u.kategori_id = k.kategori_id
WHERE u.stok_miktari < u.min_stok AND u.aktif = 1;
GO

CREATE VIEW v_musteri_ozet AS
SELECT
  m.musteri_id,
  CONCAT(m.ad, ' ', m.soyad)       AS tam_adi,
  m.email,
  m.puan,
  COUNT(s.siparis_id)              AS toplam_siparis,
  COALESCE(SUM(s.toplam_tutar), 0) AS toplam_harcama,
  MAX(s.siparis_tarihi)            AS son_siparis
FROM musteri m
LEFT JOIN siparis s ON m.musteri_id = s.musteri_id
  AND s.durum = N'Onaylandi'
GROUP BY m.musteri_id, m.ad, m.soyad, m.email, m.puan;
GO

-- Calisanlar icin maskeli view (isim gorunur, diger bilgiler maskelenir)
CREATE VIEW v_musteri_calisan AS
SELECT
  musteri_id,
  ad,
  soyad,
  LEFT(telefon, 3) + N'****' + RIGHT(telefon, 3)       AS telefon,
  LEFT(email, 2) + N'***' +
    SUBSTRING(email, CHARINDEX('@', email), LEN(email)) AS email,
  puan,
  durum
FROM musteri;
GO

-- Mudur icin tam view (her seyi gorur)
CREATE VIEW v_musteri_mudur AS
SELECT
  musteri_id, ad, soyad, telefon, email,
  kayit_tarihi, puan, durum
FROM musteri;
GO

-- ============================================
-- STORED PROCEDURE TANIMLARI
-- ============================================

CREATE PROCEDURE sp_yeni_siparis
  @musteri_id INT,
  @calisan_id INT,
  @odeme_turu NVARCHAR(30),
  @siparis_id INT OUTPUT
AS
BEGIN
  BEGIN TRY
    BEGIN TRANSACTION;
    INSERT INTO siparis (musteri_id, calisan_id, odeme_turu, durum, toplam_tutar)
    VALUES (@musteri_id, @calisan_id, @odeme_turu, N'Bekliyor', 0.00);
    SET @siparis_id = SCOPE_IDENTITY();
    COMMIT TRANSACTION;
  END TRY
  BEGIN CATCH
    ROLLBACK TRANSACTION;
    THROW;
  END CATCH
END;
GO

CREATE PROCEDURE sp_siparis_tamamla
  @siparis_id INT
AS
BEGIN
  BEGIN TRY
    BEGIN TRANSACTION;
    DECLARE @musteri_id INT;
    DECLARE @toplam     DECIMAL(10,2);
    DECLARE @puan       INT;

    SELECT @toplam = SUM(sd.miktar * sd.birim_fiyat),
           @musteri_id = s.musteri_id
    FROM siparis s
    JOIN siparis_detay sd ON s.siparis_id = sd.siparis_id
    WHERE s.siparis_id = @siparis_id
    GROUP BY s.musteri_id;

    UPDATE siparis
    SET durum = N'Onaylandi', toplam_tutar = @toplam
    WHERE siparis_id = @siparis_id;

    IF @musteri_id IS NOT NULL
    BEGIN
      SET @puan = FLOOR(@toplam / 10);
      UPDATE musteri SET puan = puan + @puan
      WHERE musteri_id = @musteri_id;
    END
    COMMIT TRANSACTION;
  END TRY
  BEGIN CATCH
    ROLLBACK TRANSACTION;
    THROW;
  END CATCH
END;
GO

-- ============================================
-- TRIGGER TANIMLARI
-- ============================================

CREATE TRIGGER trg_stok_dusur
ON siparis_detay
AFTER INSERT
AS
BEGIN
  SET NOCOUNT ON;
  IF EXISTS (
    SELECT 1 FROM inserted i
    JOIN urun u ON i.urun_id = u.urun_id
    WHERE u.stok_miktari < i.miktar
  )
  BEGIN
    RAISERROR(N'Yeterli stok yok!', 16, 1);
    ROLLBACK TRANSACTION;
    RETURN;
  END
  UPDATE u
  SET u.stok_miktari = u.stok_miktari - i.miktar
  FROM urun u JOIN inserted i ON u.urun_id = i.urun_id;

  INSERT INTO stok_hareketi (urun_id, miktar, hareket_turu, aciklama)
  SELECT urun_id, miktar, N'Cikis',
    CONCAT(N'Siparis #', siparis_id, N' icin cikis')
  FROM inserted;
END;
GO

CREATE TRIGGER trg_puan_geri_al
ON siparis
AFTER UPDATE
AS
BEGIN
  SET NOCOUNT ON;
  IF EXISTS (
    SELECT 1 FROM inserted i
    JOIN deleted d ON i.siparis_id = d.siparis_id
    WHERE d.durum = N'Onaylandi' AND i.durum = N'Iptal'
  )
  BEGIN
    UPDATE m
    SET m.puan = m.puan - FLOOR(d.toplam_tutar / 10)
    FROM musteri m
    JOIN deleted d  ON m.musteri_id = d.musteri_id
    JOIN inserted i ON d.siparis_id = i.siparis_id
    WHERE d.durum = N'Onaylandi' AND i.durum = N'Iptal'
      AND m.puan >= FLOOR(d.toplam_tutar / 10);
  END
END;
GO

CREATE TRIGGER trg_calisan_audit
ON calisan
AFTER UPDATE
AS
BEGIN
  SET NOCOUNT ON;
  INSERT INTO audit_log (tablo_adi, islem, eski_deger, yeni_deger)
  SELECT N'calisan', N'UPDATE',
    CONCAT(N'Maas: ', d.maas, N' | Rol: ', d.rol),
    CONCAT(N'Maas: ', i.maas, N' | Rol: ', i.rol)
  FROM inserted i
  JOIN deleted d ON i.calisan_id = d.calisan_id
  WHERE i.maas <> d.maas OR i.rol <> d.rol;
END;
GO

-- ============================================
-- FUNCTION TANIMLARI
-- ============================================

CREATE FUNCTION fn_musteri_segment (@musteri_id INT)
RETURNS NVARCHAR(20)
AS
BEGIN
  DECLARE @toplam  DECIMAL(10,2);
  DECLARE @segment NVARCHAR(20);
  SELECT @toplam = COALESCE(SUM(toplam_tutar), 0)
  FROM siparis
  WHERE musteri_id = @musteri_id AND durum = N'Onaylandi';
  SET @segment = CASE
    WHEN @toplam >= 1000 THEN N'Platin'
    WHEN @toplam >= 500  THEN N'Altin'
    WHEN @toplam >= 200  THEN N'Gumus'
    WHEN @toplam > 0     THEN N'Bronz'
    ELSE N'Yeni'
  END;
  RETURN @segment;
END;
GO

CREATE FUNCTION fn_urun_gelir (
  @urun_id   INT,
  @baslangic DATE,
  @bitis     DATE
)
RETURNS DECIMAL(10,2)
AS
BEGIN
  DECLARE @gelir DECIMAL(10,2);
  SELECT @gelir = COALESCE(SUM(sd.miktar * sd.birim_fiyat), 0)
  FROM siparis_detay sd
  JOIN siparis s ON sd.siparis_id = s.siparis_id
  WHERE sd.urun_id = @urun_id
    AND s.durum = N'Onaylandi'
    AND CAST(s.siparis_tarihi AS DATE) BETWEEN @baslangic AND @bitis;
  RETURN @gelir;
END;
GO

-- ============================================
-- GUVENLIK - KULLANICI VE YETKI TANIMLARI
-- ============================================

-- Mudur kullanicisi (her seyi gorebilir)
CREATE LOGIN mudur_user WITH PASSWORD = 'Mudur#2024!';
CREATE USER mudur_user FOR LOGIN mudur_user;
GRANT SELECT, INSERT, UPDATE ON SCHEMA::dbo TO mudur_user;
GRANT SELECT ON dbo.v_musteri_mudur TO mudur_user;
GO

-- Calisan kullanicisi (isim gorunur, diger bilgiler maskelenir)
CREATE LOGIN calisan_user WITH PASSWORD = 'Calisan#2024!';
CREATE USER calisan_user FOR LOGIN calisan_user;
GRANT SELECT ON dbo.urun       TO calisan_user;
GRANT SELECT ON dbo.kategori   TO calisan_user;
GRANT SELECT, INSERT ON dbo.siparis       TO calisan_user;
GRANT SELECT, INSERT ON dbo.siparis_detay TO calisan_user;
DENY  SELECT ON dbo.musteri    TO calisan_user;
GRANT SELECT ON dbo.v_musteri_calisan TO calisan_user;
GO

-- ============================================
-- TEST SORGULARI
-- ============================================

SELECT * FROM calisan;
SELECT * FROM musteri;
SELECT * FROM urun;
SELECT * FROM siparis;
SELECT * FROM v_musteri_ozet;
SELECT * FROM v_dusuk_stok;
GO
