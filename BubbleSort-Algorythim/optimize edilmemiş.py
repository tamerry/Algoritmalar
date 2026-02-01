def bubble_sort(dizi):
    n = len(dizi)
    # Tüm dizi elemanlarını gez
    for i in range(n):
        # Son i eleman zaten yerine oturduğu için n-i-1'e kadar git
        for j in range(0, n-i-1):
            # Mevcut eleman bir sonrakinden büyükse yer değiştir
            if dizi[j] > dizi[j+1]:
                dizi[j], dizi[j+1] = dizi[j+1], dizi[j]
                
    return dizi

ornek_dizi = [64, 44, 25, 12, 22, 11, 90, 124]
print("Orijinal Dizi:", ornek_dizi)

sirali_dizi = bubble_sort(ornek_dizi)

print("Sıralanmış Dizi:", sirali_dizi)
