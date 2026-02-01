import pandas as pd
from mlxtend.frequent_patterns import apriori, association_rules

# 1. Veriseti Hazırlama
data = {
    'Süt': [1, 1, 0, 1, 0, 1, 0, 1, 1, 0],
    'Ekmek': [1, 0, 1, 1, 1, 0, 1, 0, 1, 1],
    'Yağ': [0, 1, 1, 1, 1, 1, 0, 1, 1, 0],
    'Yumurta': [1, 0, 0, 1, 1, 1, 1, 0, 0, 1],
    'Peynir': [0, 1, 1, 0, 1, 1, 0, 1, 0, 1],
    'Bal': [0, 1, 0, 1, 0, 1, 1, 1, 0, 0],
    'Soda': [1, 0, 1, 0, 1, 0, 1, 0, 1, 1],
    'Meyve Suyu': [1, 1, 1, 1, 1, 0, 1, 0, 1, 1]
}
df = pd.DataFrame(data)

# 2. Sık Öğe Kümelerini Oluşturma (Support >= 0.5)
# min_support: Bir öğenin/kümenin veride görülme sıklığı eşiği
frequent_itemsets = apriori(df, min_support=0.5, use_colnames=True)

# 3. İlişkilendirme Kurallarını Oluşturma
# confidence >= 1 (Sadece %100 kesin kuralları getirir)
rules = association_rules(frequent_itemsets, metric='confidence', min_threshold=1)

# 4. Daha Okunabilir Bir Çıktı İçin Düzenleme
# frozenset tipindeki verileri virgülle ayrılmış stringlere çevirelim
rules["antecedents"] = rules["antecedents"].apply(lambda x: ', '.join(list(x)))
rules["consequents"] = rules["consequents"].apply(lambda x: ', '.join(list(x)))

# 5. Sonuçları Filtreleme ve Lift Değerine Göre Sıralama
result = rules[['antecedents', 'consequents', 'support', 'confidence', 'lift']]
result = result.sort_values(by='lift', ascending=False)

print("İlişkilendirme Kuralları (Güven = 1.0):")
print(result)

# Eğer sonuçları bir CSV dosyasına kaydetmek istersen:
# result.to_csv('market_sepet_analizi.csv', index=False)