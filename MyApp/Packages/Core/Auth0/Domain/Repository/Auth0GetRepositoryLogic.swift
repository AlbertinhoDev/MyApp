// MARK: - Auth0 Get Repository Protocol

import Foundation

protocol Auth0GetRepositoryLogic {
    func getCurrentSession() async throws -> AuthSession
}
