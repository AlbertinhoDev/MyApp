// MARK: - Authentication Error Enumeration

import Foundation

enum AuthError: LocalizedError {
    case noCredentials
    case invalidAccessToken
    case expired
    case credentialsManagerFailed(Error)
    case userCancelled
    case loginFailed(Error)
    
    var errorDescription: String? {
        switch self {
        case .noCredentials:
            return "No stored credentials"
        case .invalidAccessToken:
            return "Invalid or empty access token"
        case .expired:
            return "Session has expired"
         case .credentialsManagerFailed(let error):
            return "Failed to retrieve credentials: \(error.localizedDescription)"
          case .userCancelled:
            return nil
        case .loginFailed(let error):
            return "Login failed: \(error.localizedDescription)"
        }
    }
}
