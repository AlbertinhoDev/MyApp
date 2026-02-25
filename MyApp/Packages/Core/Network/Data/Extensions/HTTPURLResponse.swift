//MARK: - HTTPURLResponse

import Foundation

extension HTTPURLResponse {
    func validate() throws {
        switch statusCode {
        case 200...299:
            return
        case 401:
            throw APIError.unauthorized
        case 403:
            throw APIError.forbidden
        case 404:
            throw APIError.notFound
        case 422:
            throw APIError.validationFailed
        case 429:
            let retryAfter = value(forHTTPHeaderField: "Retry-After") ?? value(forHTTPHeaderField: "X-RateLimit-Reset")
            throw APIError.tooManyRequests(retryAfter: retryAfter)
        case 500...599:
            throw APIError.serverError
                    
        default:
            throw APIError.unacceptableStatusCode(statusCode)
        }
    }
}
