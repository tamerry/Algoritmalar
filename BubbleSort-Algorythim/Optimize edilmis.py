def optimized_bubble_sort(dizi):
    n = len(dizi)
    
    # Tüm dizi elemanlarını gez
    for i in range(n):
        yer_degisti = False  # Her turun başında bayrağı 'False' yapıyoruz
        
        # Son i eleman zaten yerine oturduğu için n-i-1'e kadar git
        for j in range(0, n-i-1):
            
            # Karşılaştırma yap
            if dizi[j] > dizi[j+1]:
                dizi[j], dizi[j+1] = dizi[j+1], dizi[j]
                yer_degisti = True  # Yer değiştirme olduysa bayrağı kaldır (True yap)
        
        # İç döngü bittiğinde kontrol et:
        # Eğer bu tur boyunca hiç yer değiştirme (swap) olmadıysa, liste sıralıdır.
        if not yer_degisti:
            print(f"Dizi {i+1}. turda sıralandı, döngü erken bitiriliyor.")
            break

    return dizi

# Test edelim
ornek_dizi = [1, 2, 3, 4, 5]  # Zaten sıralı bir dizi
print("Başlangıç:", ornek_dizi)
sonuc = optimized_bubble_sort(ornek_dizi)
print("Sonuç:", sonuc)