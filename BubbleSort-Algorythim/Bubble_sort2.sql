/** TEMİZLİK: ESKİ NESNELERİ SİL **/
IF OBJECT_ID('tempdb..#foo') IS NOT NULL DROP TABLE #foo;
IF OBJECT_ID('bubbleSort') IS NOT NULL DROP PROCEDURE bubbleSort;
GO

/** TABLO OLUŞTUR **/
CREATE TABLE #foo (
    [Id] INT IDENTITY (1,1) PRIMARY KEY, -- Primary Key ekledik
    [Deger] INT
);
GO

/** TABLOYU DOLDUR  **/
DECLARE @i INT = 0;
WHILE @i < 50 -- 500 yerine 50 yaptık
BEGIN
    INSERT INTO #foo ([Deger]) VALUES (CONVERT(INT, RAND() * 10000));
    SET @i = @i + 1;
END
GO

/** BUBBLE SORT PROSEDÜRÜ **/
CREATE PROCEDURE bubbleSort 
AS 
BEGIN
    SET NOCOUNT ON; -- Gereksiz "1 row affected" mesajlarını gizler

    -- İşlem yapacağımız geçici tabloyu oluştur
    CREATE TABLE #SortTable (
        [Sira] INT,
        [Deger] INT
    );

    -- Ana tablodan verileri çek (Array mantığı oluşturuyoruz)
    INSERT INTO #SortTable ([Sira], [Deger])
    SELECT 
        ROW_NUMBER() OVER(ORDER BY [Id] ASC), 
        [Deger]
    FROM #foo;

    DECLARE @takas BIT = 1;      -- Döngü devam etsin mi?
    DECLARE @sayac INT = 1;      -- İç döngü sayacı
    DECLARE @toplamSayi INT;     -- Dizinin uzunluğu
    DECLARE @val1 INT, @val2 INT; -- Karşılaştırılacak değerler

    SELECT @toplamSayi = COUNT(*) FROM #SortTable;

    -- Eğer veri yoksa veya 1 taneyse çık
    IF (@toplamSayi < 2) 
    BEGIN
        PRINT 'Sıralanacak yeterli veri yok.';
        SELECT * FROM #SortTable;
        RETURN;
    END

    -- Algoritma Başlıyor
    WHILE (@takas = 1) 
    BEGIN
        SET @takas = 0; -- Her turun başında "takas olmadı" varsayalım
        SET @sayac = 1;

        -- İç Döngü: Listenin sonuna kadar (veya optimize edilirse sıralanmamış kısma kadar) git
        -- @toplamSayi her dış döngüde azaltılarak optimizasyon yapılabilir, 
        -- ancak temel mantık için sabit bırakıyoruz.
        WHILE (@sayac < @toplamSayi) 
        BEGIN
            -- Yan yana iki değeri al
            SELECT @val1 = [Deger] FROM #SortTable WHERE [Sira] = @sayac;
            SELECT @val2 = [Deger] FROM #SortTable WHERE [Sira] = @sayac + 1;

            -- Eğer soldaki sayı sağdakinden büyükse YER DEĞİŞTİR (SWAP)
            IF (@val1 > @val2) 
            BEGIN
                -- Id (Sira) değiştirmek yerine DEĞERLERİ değiştirmek daha performanslıdır (2 Update vs 3 Update)
                UPDATE #SortTable SET [Deger] = @val2 WHERE [Sira] = @sayac;
                UPDATE #SortTable SET [Deger] = @val1 WHERE [Sira] = @sayac + 1;
                
                SET @takas = 1; -- Takas yapıldı, döngü devam etmeli
            END
        
            SET @sayac = @sayac + 1;
        END
        
        -- OPTİMİZASYON: Her tam turda en büyük eleman en sağa itildiği için
        -- bir sonraki turda son elemanı kontrol etmeye gerek yoktur.
        SET @toplamSayi = @toplamSayi - 1; 
    END

    
    
    -- Temizlik
    DROP TABLE #SortTable;
END
GO

/** TEST ET **/


PRINT '--- SQL ORDER BY SONUCU (Doğrulama) ---';
SELECT * FROM #foo ORDER BY [Deger] ASC;