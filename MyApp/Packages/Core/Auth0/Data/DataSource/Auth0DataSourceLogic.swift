// MARK: - Auth0 Data Source Protocol

import Foundation

protocol Auth0DataSourceLogic {
    func login(screenHint: String?) async throws -> AuthSession
    func logout() async
}
