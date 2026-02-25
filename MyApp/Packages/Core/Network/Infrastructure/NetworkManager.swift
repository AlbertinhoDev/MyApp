// MARK: - NetworkManager

import Foundation

final class NetworkManager{
    private let auth0Manager: Auth0TokenDataSourceLogic
    
    init(
        auth0Manager: Auth0TokenDataSourceLogic = Auth0TokenManager()
    ) {
        self.auth0Manager = auth0Manager
    }
}

extension NetworkManager: NetworkDataSourceLogic {
    func fetchData(endpoint: Endpoint) async throws -> Data {
        let (data, httpURLResponse) = try await performRequest(endpoint: endpoint)
        try httpURLResponse.validate()
        return data
    }
    
    private func performRequest(endpoint: Endpoint) async throws -> (Data, HTTPURLResponse) {
        let token = try await auth0Manager.getCurrentSession()
        let urlRequest = endpoint.makeURLRequest(token: token)
        let (data, httpURLResponse) = try await URLSession.shared.data(for: urlRequest)
        
        guard let httpURLResponse = httpURLResponse as? HTTPURLResponse else {
            fatalError("Invalid URL response")
        }
        
        return (data, httpURLResponse)
    }
}
