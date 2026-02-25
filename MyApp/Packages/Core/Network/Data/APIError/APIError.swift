// MARK: - APIError

import Foundation

enum APIError: Error {
    case unauthorized
    case forbidden
    case notFound
    case validationFailed
    case tooManyRequests(retryAfter: String?)
    case serverError
    case unacceptableStatusCode(Int)
    case network(Error)
    
    var localizedDescription: String {
        switch self {
        case .unauthorized:
            return "Please sign in to continue"
        case .forbidden:
            return "You don't have permission to perform this action"
        case .notFound:
            return "The requested resource was not found"
        case .validationFailed: 
            return "Please check the entered data"
        case .tooManyRequests:
            return "Too many attempts. Try again later"
        case .serverError:
            return "Server error. Please try again later"
        case .unacceptableStatusCode(let code):
            return "Server returned an error: \(code)"
        case .network(let error):
            return error.localizedDescription
        }
    }
}
