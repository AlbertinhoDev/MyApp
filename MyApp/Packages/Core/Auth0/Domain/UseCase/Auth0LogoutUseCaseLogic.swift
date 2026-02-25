// MARK: - Auth0 Logout Use Case Implementation

protocol Auth0LogoutUseCaseLogic {
    func execute() async
}

final class Auth0LogoutUseCaseImplement {
    private let repository: Auth0LogoutRepositoryLogic
    
    init(
        repository: Auth0LogoutRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension Auth0LogoutUseCaseImplement: Auth0LogoutUseCaseLogic {
    func execute() async {
        await repository.logout()
    }
}
