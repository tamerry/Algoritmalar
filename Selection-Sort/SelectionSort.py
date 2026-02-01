def selection_sort(dizi):
    n = len(dizi)
    # Diziyi baştan sona gez
    for i in range(n):
        # İlk elemanı en küçük kabul et
        min_index = i
        
        # Kalan elemanlar arasında daha küçüğü var mı diye bak
        for j in range(i + 1, n):
            if dizi[j] < dizi[min_index]:
                min_index = j
                
        # Eğer daha küçük bir şey bulduysak, yer değiştir
        if min_index != i:
            dizi[i], dizi[min_index] = dizi[min_index], dizi[i]
            
    return dizi

# Test
sayilar = [64, 25, 12, 22, 11]
print("Sıralanmamış:", sayilar)
sirali = selection_sort(sayilar)
print("Sıralanmış:  ", sirali)