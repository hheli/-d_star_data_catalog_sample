# -d_star_data_catalog_sample
Полная структура

data_catalog/
├── 📄 catalog-index.yml                 # Главный индекс
├── 📁 shared/                           # Общие ресурсы
│   ├── 📄 owners.yml                    # Владельцы и команды
│   ├── 📄 tags.yml                      # Теги и классификация
│   ├── 📄 data_dictionary.yml           # Словарь данных
│   ├── 📄 business_metrics.yml          # Бизнес-метрики и KPI
│   ├── 📄 data_quality_rules.yml        # Сквозные проверки качества
│   └── 📄 naming_conventions.yml        # Стандарты именования
├── 📁 sources/                          # Источники данных
│   ├── 📄 postgres-production.yml       # Prod база данных
│   ├── 📄 postgres-analytics.yml        # Analytics база
│   ├── 📄 snowflake-dw.yml              # Хранилище данных
│   ├── 📄 s3-raw-lake.yml               # Data Lake
│   ├── 📄 api-payments.yml              # Платежный API
│   ├── 📄 mongodb-users.yml             # MongoDB пользователей
│   └── 📄 redshift-lakehouse.yml        # Lakehouse
├── 📁 monitoring/                       # Мониторинг и алертинг
│   ├── 📄 data_quality_alerts.yml       # Правила алертинга
│   ├── 📄 quality_dashboard.yml         # Метрики качества
│   ├── 📄 sla_monitoring.yml            # SLA и SLO
│   └── 📄 usage_metrics.yml             # Метрики использования
├── 📁 scripts/                          # Утилиты и автоматизация
│   ├── 📄 build-catalog.sh              # Сборка каталога
│   ├── 📄 validate-catalog.py           # Валидация структуры
│   ├── 📄 run-quality-checks.py         # Запуск проверок качества
│   ├── 📄 sync-dbt-to-catalog.py        # Синхронизация с dbt
│   └── 📄 generate-lineage.py           # Генерация lineage
├── 📁 templates/                        # Шаблоны для новых источников
│   ├── 📄 rdbms-source-template.yml
│   ├── 📄 data-lake-template.yml
│   ├── 📄 api-source-template.yml
│   └── 📄 dwh-table-template.yml
└── 📁 docs/                             # Документация
    ├── 📄 onboarding-guide.md           # Руководство для новичков
    ├── 📄 contribution-guide.md         # Как вносить изменения
    └── 📄 api-reference.md              # API каталога



 Структура  Data Quality

 data_catalog/
├── sources/
│   ├── postgres-production.yml     # ✅ Table-level DQ
│   ├── snowflake-dw.yml           # ✅ Table-level DQ  
│   └── s3-raw-lake.yml            # ✅ Table-level DQ
├── shared/
│   ├── data_quality_rules.yml     # ✅ Cross-table DQ
│   └── business_metrics.yml       # ✅ Metric-level DQ
├── monitoring/
│   ├── data_quality_alerts.yml    # ✅ Alerting rules
│   └── quality_dashboard.yml      # ✅ DQ metrics
└── scripts/
    ├── run_quality_checks.py      # ✅ Execution
    └── quality_reporter.py        # ✅ Reporting




🎯 Итог - где искать Data Quality
Уровень	Где находится	Кто отвечает
Таблица	В sources/*.yml внутри каждого table:	DWH-аналитик, Data Engineer
Колонка	В columns: внутри таблицы	DWH-аналитик
Сквозные проверки	shared/data_quality_rules.yml	DWH-аналитик
Бизнес-метрики	shared/business_metrics.yml	DWH-аналитик, Business Analyst
Алертинг	monitoring/data_quality_alerts.yml	Data Engineer
DWH-аналитик в основном работает с:

✅ Table-level DQ в файлах источников

✅ Business metrics DQ в shared файлах

✅ Cross-table DQ для проверки согласованности

Это позволяет ему владеть качеством данных на всех этапах - от сырых данных до бизнес-метрик.