# Market Sepet Analizi (Association Rules) 🛒

Bu proje, bir marketten yapılan alışveriş verilerini kullanarak müşteri eğilimlerini ve ürünler arasındaki gizli ilişkileri **Apriori Algoritması** ile analiz eder. Hangi ürünlerin birlikte alınma ihtimalinin daha yüksek olduğunu belirleyerek stratejik kararlar (promosyon, raf düzeni vb.) alınmasına yardımcı olur.



## 🧠 Kullanılan Algoritma: Apriori
Apriori, birliktelik kuralı madenciliğinde (Association Rule Mining) kullanılan klasik bir algoritmadır. Üç temel metrik üzerine kuruludur:

* **Support (Destek):** Bir ürün kümesinin tüm işlemler içinde ne kadar sıklıkla geçtiğini gösterir.
* **Confidence (Güven):** A ürünü alındığında B ürününün alınma olasılığıdır.
* **Lift (Kaldıraç):** A ürününün alınmasının, B ürününün satışını ne kadar artırdığını gösterir ($Lift > 1$ ise güçlü ilişki vardır).



## 🛠️ Kurulum
Bu projeyi çalıştırmak için Python ve aşağıdaki kütüphanelerin yüklü olması gerekir:

```python
pip install pandas mlxtend
```
# Analizi başlatmak için kullanılan temel fonksiyonlar
```python
frequent_itemsets = apriori(df, min_support=0.5, use_colnames=True)
rules = association_rules(frequent_itemsets, metric='confidence', min_threshold=1)
```

## 📊 Analiz Sonuçları (Gerçek Veriler)

Aşağıdaki tablo, algoritmanın veri seti üzerinde ürettiği gerçek sonuçları temsil etmektedir:

| Antecedents (Önceki Ürün) | Consequents (Sonraki Ürün) | Support | Confidence | Lift |
| :--- | :--- | :---: | :---: | :---: |
| **Peynir** | Meyve Suyu | 0.6 | 1.0 | 1.111 |
| **Yağ** | Meyve Suyu | 0.7 | 1.0 | 1.111 |
| **Süt, Yağ** | Meyve Suyu | 0.5 | 1.0 | 1.111 |
| **Ekmek, Yağ** | Meyve Suyu | 0.5 | 1.0 | 1.111 |
| **Soda** | Ekmek | 0.6 | 1.0 | 1.428 |
| **Soda, Meyve Suyu** | Ekmek | 0.5 | 1.0 | 1.428 |

📈 İş Zekası KazanımlarıÇapraz Satış: Lift değeri yüksek çıkan ürün grupları aynı raflara veya birbirine yakın bölgelere yerleştirilebilir.Stratejik Promosyon: Güven oranı (Confidence) yüksek olan ikililer için "Bunu alana şu ürün %20 indirimli" kampanyaları kurgulanabilir.

💡 Geliştirme ÖnerileriVeri setindeki işlem sayısını artırarak daha istatistiksel sonuçlar elde edilebilir.min_support değeri düşürülerek daha nadir fakat değerli ürün birliktelikleri keşfedilebilir.Bu proje bir veri bilimi uygulaması örneğidir.

1. Algoritma Akış Diyagramı (Flowchart)
Bu diyagram, algoritmanın "Support" değerini kontrol ederek zayıf olanları nasıl elediğini (Budama/Pruning) gösterir.
```mermaid
graph TD
    A[Başla: Tüm Ürünleri Listele] --> B[Sık Geçen Öğeleri Say - C1]
    B --> C{Support >= min_support?}
    C -- Hayır --> D[Öğeyi Ele - Budama]
    C -- Evet --> E[Sık Küme Listesine Ekle - L1]
    E --> F[Öğeleri Birleştirerek Yeni Adaylar Oluştur - C2]
    F --> G[Tekrar Say ve Support Kontrolü Yap]
    G --> H{Yeni Küme Bulundu mu?}
    H -- Evet --> E
    H -- Hayır --> I[Birliktelik Kurallarını Oluştur]
    I --> J[Confidence ve Lift Hesapla]
    J --> K[Sonuçları Raporla]

```
2. Sepet Analizi İlişki Şeması (Association Logic)
Müşterinin sepetine bir ürün eklediğinde algoritmanın arka planda kuralları nasıl eşleştirdiğini gösteren yapı:

```mermaid
graph LR
    subgraph Müşteri_Sepeti
        ItemA[Süt]
        ItemB[Ekmek]
    end

    subgraph Apriori_Motoru
        Rule1{Kural Kontrolü}
        Support[Destek Ölçümü]
        Conf[Güven Ölçümü]
    end

    subgraph Öneri_Sistemi
        Target[Meyve Suyu]
    end

    ItemA --> Rule1
    ItemB --> Rule1
    Rule1 --> Support
    Support --> Conf
    Conf -->|Güven > 0.8| Target
```