// MARK: - Auth0 Token Manager Implementation

import Auth0
import AuthenticationServices
import Combine
import Foundation
import SwiftUI

final class Auth0TokenManager {
    private(set) var accessToken: String?
    private let credentialsManager = CredentialsManager(authentication: Auth0.authentication())
}

extension Auth0TokenManager: Auth0TokenDataSourceLogic {
    func getCurrentSession() async throws -> AuthSession {
        let hasValidCredentials = credentialsManager.hasValid()
        
        guard hasValidCredentials else {
            accessToken = nil
            throw AuthError.noCredentials
        }
        
        do {
            let credentials = try await credentialsManager.credentials()
            let token = credentials.accessToken.trimmingCharacters(in: .whitespacesAndNewlines)

            guard !token.isEmpty else {
                accessToken = nil
                throw AuthError.invalidAccessToken
            }

            accessToken = token
            return AuthSession(accessToken: token)
        } catch let error as AuthError {
            self.accessToken = nil
            throw error
        } catch {
            self.accessToken = nil
            throw AuthError.credentialsManagerFailed(error)
        }
    }
}
