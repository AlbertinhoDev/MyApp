// MARK: - Auth0 Get Use Case Implementation

import Foundation

protocol Auth0GetUseCaseLogic {
    func execute() async throws-> AuthSession
}

final class Auth0GetUseCaseImplement {
    private let repository: Auth0GetRepositoryLogic
    
    init(
        repository: Auth0GetRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension Auth0GetUseCaseImplement: Auth0GetUseCaseLogic {
    func execute() async throws -> AuthSession {
        try await repository.getCurrentSession()
    }
}

