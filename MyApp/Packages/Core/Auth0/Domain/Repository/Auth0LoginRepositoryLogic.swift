// MARK: - Auth0 Login Repository Protocol

protocol Auth0LoginRepositoryLogic {
    func login(screenHint: String?) async throws -> AuthSession
}
