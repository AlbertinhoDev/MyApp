// MARK: - GetUserDefaultsUseCase

import Foundation

protocol GetUserDefaultsUseCaseLogic {
    func execute<T>(forKey key: String, defaultValue: T) -> T
}

final class GetUserDefaultsUseCaseImplement {
    private let repository: GetUserDafaultsRepositoryLogic
    
    init(
        repository: GetUserDafaultsRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension GetUserDefaultsUseCaseImplement: GetUserDefaultsUseCaseLogic {
    func execute<T>(forKey key: String, defaultValue: T) -> T {
        repository.get(forKey: key, defaultValue: defaultValue)
    }
}
