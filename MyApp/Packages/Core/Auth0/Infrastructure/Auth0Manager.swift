// MARK: - Auth0 Manager Implementation

import Auth0
import AuthenticationServices
import Combine
import Foundation
import SwiftUI

@MainActor
final class Auth0Manager {
    private var errorMessage: String?
    private let credentialsManager = CredentialsManager(authentication: Auth0.authentication())
}

extension Auth0Manager: Auth0DataSourceLogic {
    func login(screenHint: String?) async throws -> AuthSession {
        errorMessage = nil
            
        do {
            var webAuth = Auth0
                .webAuth()
                .scope("openid profile email offline_access")
                .useEphemeralSession()
                
            if let screenHint = screenHint {
                webAuth = webAuth.parameters(["screen_hint": screenHint])
            }
            
            let credentials = try await webAuth.start()
            
            let storeSuccess = credentialsManager.store(credentials: credentials)
            
            guard storeSuccess else {
                throw AuthError.loginFailed(NSError(domain: "CredentialsManager", code: -1, userInfo: [NSLocalizedDescriptionKey: "Не удалось сохранить учётные данные"]))
            }
                
            let token = credentials.accessToken.trimmingCharacters(in: .whitespacesAndNewlines)
                
            guard !token.isEmpty else {
                throw AuthError.invalidAccessToken
            }
                
            return AuthSession(accessToken: token)
        } catch URLError.cancelled, ASWebAuthenticationSessionError.canceledLogin {
            throw AuthError.userCancelled
        } catch {
            let authError = AuthError.loginFailed(error)
            errorMessage = authError.errorDescription ?? "Неизвестная ошибка входа"
            throw authError
        }
    }

    func logout() async {
        let _ = credentialsManager.clear()
    }
}
