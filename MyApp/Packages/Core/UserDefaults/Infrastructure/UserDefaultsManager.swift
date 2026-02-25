//MARK: - UserDefaults storage manager

import Foundation

final class UserDefaultsManager {
    private let defaults: UserDefaults

    init(
        defaults: UserDefaults = .standard
    ) {
        self.defaults = defaults
    }
}

extension UserDefaultsManager: UserDefaultsDataSourceLogic {
    func set<T>(value: T, forKey key: String) {
        defaults.set(value, forKey: key)
    }
    
    func get<T>(forKey key: String, defaultValue: T) -> T {
        defaults.object(forKey: key) as? T ?? defaultValue
    }
}
