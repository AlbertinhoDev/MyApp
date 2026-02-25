// MARK: - UserDefaults Service Protocol

extension Login {
    protocol UserDefaultsServiceLogic {
        func set<T>(value: T, forKey key: String)
        func get<T>(forKey key: String, defaultValue: T) -> T
    }
}
