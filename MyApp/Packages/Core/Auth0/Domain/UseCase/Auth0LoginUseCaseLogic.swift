// MARK: - Auth0 Login Use Case Implementation

protocol Auth0LoginUseCaseLogic {
    func execute(screenHint: String?) async throws -> AuthSession
}

final class Auth0LoginUseCaseImplement {
    private let repository: Auth0LoginRepositoryLogic
    
    init(
        repository: Auth0LoginRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension Auth0LoginUseCaseImplement: Auth0LoginUseCaseLogic {
    func execute(screenHint: String?) async throws -> AuthSession {
        try await repository.login(screenHint: screenHint)
    }
}
