#!/usr/bin/env python3
# scripts/validate-catalog.py

import yaml
import os
from pathlib import Path

def validate_catalog():
    """Валидация структуры Data Catalog"""
    
    # Загружаем главный индекс
    with open('catalog-index.yml', 'r') as f:
        index = yaml.safe_load(f)
    
    # Проверяем существование всех файлов источников
    for source in index['sources']:
        source_file = source['file']
        if not os.path.exists(source_file):
            raise FileNotFoundError(f"Source file not found: {source_file}")
    
    # Проверяем общие ресурсы
    shared_files = ['shared/owners.yml', 'shared/tags.yml', 'shared/data_dictionary.yml']
    for shared_file in shared_files:
        if not os.path.exists(shared_file):
            raise FileNotFoundError(f"Shared file not found: {shared_file}")
    
    print("✅ Catalog structure is valid")

if __name__ == "__main__":
    validate_catalog()