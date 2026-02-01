def quick_sort(dizi):
    if len(dizi) <= 1:
        return dizi
    
    pivot = dizi[len(dizi) // 2]  # Orta elemanı pivot seçelim
    sol = [x for x in dizi if x < pivot]
    orta = [x for x in dizi if x == pivot]
    sag = [x for x in dizi if x > pivot]
    
    return quick_sort(sol) + orta + quick_sort(sag)

# Kullanım:
liste = [3, 6, 8, 10, 1, 2, 1]
print(quick_sort(liste))