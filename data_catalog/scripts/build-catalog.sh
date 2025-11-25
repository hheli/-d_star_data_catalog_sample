#!/bin/bash
# scripts/build-catalog.sh

#!/bin/bash
set -e

echo "🔨 Building Data Catalog..."

# Создаем директорию для сборки
mkdir -p ./build

# Начинаем с главного индекса
cat ./catalog-index.yml > ./build/full-catalog.yml

# Добавляем разделитель
echo -e "\n# ========== SHARED DEFINITIONS ==========\n" >> ./build/full-catalog.yml

# Добавляем общие ресурсы
for shared_file in ./shared/*.yml; do
    echo -e "\n---\n" >> ./build/full-catalog.yml
    cat "$shared_file" >> ./build/full-catalog.yml
done

# Добавляем источники
echo -e "\n# ========== DATA SOURCES ==========\n" >> ./build/full-catalog.yml

for source_file in ./sources/*.yml; do
    echo -e "\n---\n" >> ./build/full-catalog.yml
    cat "$source_file" >> ./build/full-catalog.yml
done

# Добавляем мониторинг
echo -e "\n# ========== MONITORING ==========\n" >> ./build/full-catalog.yml

for monitoring_file in ./monitoring/*.yml; do
    echo -e "\n---\n" >> ./build/full-catalog.yml
    cat "$monitoring_file" >> ./build/full-catalog.yml
done

echo "✅ Data Catalog built successfully: ./build/full-catalog.yml"
echo "📊 Stats:"
echo "   - Sources: $(find ./sources -name "*.yml" | wc -l)"
echo "   - Tables: $(grep -r "name:" ./sources/*.yml | grep -v "source:" | wc -l)"