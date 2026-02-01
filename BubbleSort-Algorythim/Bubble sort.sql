-- 1. Verileri tutacak geçici bir tablo oluştur (Array mantığı)
DECLARE @Dizi TABLE (Id INT IDENTITY(1,1), Deger INT);

-- 2. Rastgele verileri ekle [5, 1, 4, 2, 8]
INSERT INTO @Dizi (Deger) VALUES (5), (1), (4), (2), (8);

-- Değişkenleri tanımla
DECLARE @i INT = 1;         -- Dış döngü sayacı
DECLARE @j INT = 1;         -- İç döngü sayacı
DECLARE @SayiAdedi INT;     -- Dizinin uzunluğu (N)
DECLARE @Gecici INT;        -- Swap işlemi için temp değişken
DECLARE @Val1 INT;          -- Soldaki sayı
DECLARE @Val2 INT;          -- Sağdaki sayı

-- Tablodaki eleman sayısını al
SELECT @SayiAdedi = COUNT(*) FROM @Dizi;

-- BUBBLE SORT ALGORİTMASI BAŞLIYOR --
WHILE @i <= @SayiAdedi
BEGIN
    SET @j = 1;
    
    -- İç döngü: Her turda bir baloncuk (en büyük sayı) sona taşınır
    WHILE @j <= @SayiAdedi - @i
    BEGIN
        -- Yan yana iki değeri al (Dizi[j] ve Dizi[j+1])
        SELECT @Val1 = Deger FROM @Dizi WHERE Id = @j;
        SELECT @Val2 = Deger FROM @Dizi WHERE Id = @j + 1;

        -- Karşılaştırma: Eğer soldaki > sağdaki ise YER DEĞİŞTİR (SWAP)
        IF @Val1 > @Val2
        BEGIN
            UPDATE @Dizi SET Deger = @Val2 WHERE Id = @j;
            UPDATE @Dizi SET Deger = @Val1 WHERE Id = @j + 1;
        END

        SET @j = @j + 1;
    END

    SET @i = @i + 1;
END
-- ALGORİTMA BİTTİ --

-- 3. Sonucu göster
SELECT * FROM @Dizi ORDER BY Id ASC;