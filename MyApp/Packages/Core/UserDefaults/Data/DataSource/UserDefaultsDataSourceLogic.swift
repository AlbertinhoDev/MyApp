//MARK: - Protocol for describing methods for working with UserDefaults

import Foundation

protocol UserDefaultsDataSourceLogic {
    func set<T>(value: T, forKey key: String)
    func get<T>(forKey key: String, defaultValue: T) -> T
}
