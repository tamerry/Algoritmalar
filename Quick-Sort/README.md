# Quick Sort Algorithm Implementation 🚀

Bu depo, **Quick Sort (Hızlı Sıralama)** algoritmasının Python dilindeki anlaşılır ve optimize edilmiş bir uygulamasını içermektedir.



## 📌 Algoritma Mantığı
Quick Sort, "Parçala ve Fethet" stratejisini kullanır. Bir **pivot** seçer ve diziyi bu pivota göre ikiye böler. Bu işlem alt diziler için tekrarlanarak sıralama tamamlanır.

### Performans Tablosu
| Durum | Zaman Karmaşıklığı |
| :--- | :--- |
| **En İyi Senaryo** | O(n \log n) |
| **Ortalama Senaryo** | O(n \log n) |
| **En Kötü Senaryo** | O(n^2) |

```mermaid
sequenceDiagram
    participant D as Ana Dizi
    participant P as Pivot
    participant S as Sol (Küçükler)
    participant G as Sağ (Büyükler)

    D->>P: Pivot Seç (Orta Eleman)
    D->>S: Küçükleri Ayır
    D->>G: Büyükleri Ayır
    Note over S,G: Özyinelemeli İşlem Başlar
    S-->>D: Sıralanmış Sol
    G-->>D: Sıralanmış Sağ
    D->>D: [Sol + Pivot + Sağ] Birleştir

```


🤝 Katkıda Bulunma
Her türlü iyileştirme önerisine açığım! Lütfen bir Pull Request açmaktan çekinmeyin.

📄 Lisans
Bu proje MIT Lisansı ile lisanslanmıştır.