// MARK: - SetUserDefaultsUseCase

import Foundation

protocol SetUserDefaultsUseCaseLogic {
    func execute<T>(value: T, forKey key: String)
}

final class SetUserDefaultsUseCaseImplement {
    private let repository: SetUserDafaultsRepositoryLogic
    
    init(
        repository: SetUserDafaultsRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension SetUserDefaultsUseCaseImplement: SetUserDefaultsUseCaseLogic {
    func execute<T>(value: T, forKey key: String) {
        repository.set(value: value, forKey: key)
    }
}
