//MARK: - NetworkUseCase, NetworkUseCaseImplement

import Foundation

protocol NetworkUseCaseLogic {
    func execute(endpoint: Endpoint) async throws -> Data
}

final class NetworkUseCaseImplement {
    private let repository: NetworkRepositoryLogic
    
    init(
        repository: NetworkRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension NetworkUseCaseImplement: NetworkUseCaseLogic {
    func execute(endpoint: Endpoint) async throws -> Data {
        try await repository.fetchData(endpoint: endpoint)
    }
}
