// MARK: - GetUserDafaultsRepositoryLogic

import Foundation

protocol GetUserDafaultsRepositoryLogic {
    func get<T>(forKey key: String, defaultValue: T) -> T
}
