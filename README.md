# My-App

О проекте
Копия iOS-приложения, которое создается для стартап-проекта. UI элементы, текста, визуальное составляющее были измененны в целях соблюдения корпоративной тайны. При этом был сохранен код (архитектура, сервисы). Приложение в процессе разработки. Оно реализуется с упором на масштабируемую архитектуру, устойчивость к сетевым условиям и чистую навигацию между независимыми пользовательскими потоками.

**Технологии и архитектура**
1) Swift, SwiftUI, Combine, CoreLocation, CoreData
2) Архитектурные подходы: MVVM, Coordinator/Router, Assembly + DI
3) Применение принципов SOLID через протоколы, декомпозицию ответственности и инверсию зависимостей
4) OAuth 2.0 (Auth2.0) для авторизации
5) UserDefaults для легковесных настроек/флагов
6) CoreData для дальнейшего сохранения кэша
7) Keychain для безопасного хранения чувствительных данных
8) Почти полностью настроенный слой API-сервисов (структурированные запросы, сервисные интерфейсы, разделение по доменам)
9) Мониторинг сетевого состояния (отслеживание наличия интернета)
10) Многопоточность и асинхронная обработка пользовательских и системных событий
11) Геолокация/GPS и обработка permission-сценариев
12) Единые источники правды для UI: цвета, локализации, переиспользуемые UI-компоненты
13) Кастомные UI-модификаторы для адаптации интерфейса под разные устройства
14) Поддержка уникальных вложенных flow-сценариев (nested flows) без смешивания бизнес-логики экранов
15) Интеграция сторонних библиотек для ускорения разработки и повышения качества UX
16) Учет edge-cases для UX: корректная работа с клавиатурой и фокусом ввода, синхронизация анимаций и переходов и обработка асинхронных событий разрешений
    
**Summary**
Проект демонстрирует опыт в проектировании production-архитектуры iOS-приложения: от безопасной авторизации и хранения данных до устойчивой навигации, масштабируемого сервисного слоя и адаптивного UI.

**==============================================================================================**

About the Project
A copy of an iOS application being developed for a startup project. UI elements, texts, and visual components have been modified to comply with corporate confidentiality requirements. The core code (architecture, services) has been preserved. The application is still under active development. It is being built with a focus on scalable architecture, resilience to network conditions, and clean navigation between independent user flows.
Technologies and Architecture

**Technology and architecture**
1) Swift, SwiftUI, Combine, CoreLocation, CoreData
2) Architectural approaches: MVVM, Coordinator/Router, Assembly + DI
3) Application of SOLID principles through protocols, responsibility decomposition, and dependency inversion
4) OAuth 2.0 for authorization
5) UserDefaults for lightweight settings/flags
6) CoreData for future caching
7) Keychain for secure storage of sensitive data
8) Nearly fully configured API service layer (structured requests, service interfaces, domain separation)
9) Network state monitoring (internet availability tracking)
10) Multithreading and asynchronous handling of user and system events
11) Geolocation/GPS and permission scenario handling
12) Single sources of truth for UI: colors, localizations, reusable UI components
13) Custom UI modifiers for interface adaptation across different devices
14) Support for unique nested flow scenarios without mixing business logic between screens
15) Integration of third-party libraries to accelerate development and improve UX quality
16) Edge-case handling for UX: correct keyboard and input focus behavior, animation and transition synchronization, and asynchronous permission event processing

**Summary**
The project demonstrates experience in designing production-grade iOS application architecture: from secure authorization and data storage to robust navigation, a scalable service layer, and adaptive UI.
