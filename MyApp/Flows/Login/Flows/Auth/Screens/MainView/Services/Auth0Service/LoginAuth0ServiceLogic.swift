// MARK: - Auth0 Service Protocol

import Foundation

extension Login.Auth.Main {
    protocol Auth0ServiceLogic {
        func login(screenHint: String?) async -> Bool
        func logout() async
    }
}
