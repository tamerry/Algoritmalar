# 🫧 Bubble Sort (Baloncuk Sıralaması)

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Python](https://img.shields.io/badge/python-3.x-yellow.svg)
![SQL](https://img.shields.io/badge/SQL-T--SQL-red.svg)

Bu depo, bilgisayar bilimlerinin en temel sıralama algoritmalarından biri olan **Bubble Sort**'un çalışma mantığını, karmaşıklık analizini ve **Python** ile **SQL (T-SQL)** dillerindeki optimize edilmiş uygulamalarını içerir.

## 📖 Algoritma Mantığı

Bubble Sort, listeyi defalarca tarayarak yan yana duran elemanları karşılaştırır. Eğer soldaki eleman sağdakinden büyükse yerlerini değiştirir (swap). Bu işlem, liste sıralanana kadar devam eder. Her geçişte, o turun en büyük elemanı dizinin sonuna "baloncuk gibi" yükselir.

### Akış Şeması
```mermaid
graph TD;
    A([Başla]) --> B{Liste Sıralı mı?};
    B -- Hayır --> C["Döngü Başlat i=0"];
    C --> D["İç Döngü j=0"];
    D --> E{"Dizi[j] > Dizi[j+1]?"};
    E -- Evet --> F[Yer Değiştir / Swap];
    E -- Hayır --> G[Devam Et];
    F --> G;
    G --> H{İç Döngü Bitti mi?};
    H -- Hayır --> D;
    H -- Evet --> I{Hiç Takas Oldu mu?};
    I -- Evet --> C;
    I -- Hayır --> J([Bitti / Dizi Sıralı]);
    B -- Evet --> J;
```

🛠 Nasıl Çalıştırılır?
Python: python bubble_sort.py komutunu terminalde çalıştırın.
Python: python bubble_sort2.py komutunu terminalde çalıştırın.

SQL: Kod bloğunu SSMS (SQL Server Management Studio) üzerinde çalıştırın ve EXEC bubbleSort komutunu verin.

🤝 Katkıda Bulunma
Hatalı bir yer gördüyseniz veya daha iyi bir optimizasyon öneriniz varsa lütfen Pull Request gönderin.

📝 Lisans
MIT