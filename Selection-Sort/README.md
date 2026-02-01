Selection Sort (Seçmeli Sıralama), Bubble Sort'a göre biraz daha "sakin" ama yine de temel bir sıralama algoritmasıdır. Sürekli yer değiştirmek yerine, her turda en küçük elemanı bulup (seçip) olması gereken yere koyar.

Nasıl Çalışır?
Dizinin tamamını tara, en küçük sayıyı bul.

Bu en küçük sayıyı en baştaki sayı ile yer değiştir (Swap).

Artık 1. sıradaki eleman yerleşti. İkinci sıraya geç ve kalanlar arasından en küçüğü bulup 2. sıraya koy.

Dizi bitene kadar bunu tekrarla.


Akış şeması 

```mermaid
graph TD;
    A([Başla]) --> B["Döngü Başlat (i = 0)"];
    B --> C["En Küçük Kabul Et (min_index = i)"];
    C --> D["İç Döngü (j = i + 1)"];
    D --> E{"Dizi[j] < Dizi[min_index]?"};
    E -- Evet --> F["min_index = j (Yeni En Küçük)"];
    E -- Hayır --> G[Devam Et];
    F --> G;
    G --> H{İç Döngü Bitti mi?};
    H -- Hayır --> D;
    H -- Evet --> I["Swap (Dizi[i] ile Dizi[min_index])"];
    I --> J{Dış Döngü Bitti mi?};
    J -- Hayır --> B;
    J -- Evet --> K([Bitti / Dizi Sıralı]);

```

Bubble Sort vs Selection Sort FarkıBubble Sort: Yan yana olanları sürekli kıyaslar ve sürekli yer değiştirir. Çok fazla "swap" işlemi yapar.
Selection Sort: Taramayı yapar, en küçüğü bulur ve tur başına sadece 1 kez yer değiştirme yapar.Zaman Karmaşıklığı: İkisi de matematikte O(n^2)$ olarak geçer (yani yavaştır), ama Selection Sort genellikle Bubble Sort'tan bir tık daha hızlı çalışır çünkü daha az yazma (swap) işlemi yapar