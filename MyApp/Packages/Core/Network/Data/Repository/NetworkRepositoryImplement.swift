//MARK: - NetworkRepositoryImplement

import Foundation

final class NetworkRepositoryImplement {
    private let dataSource: NetworkDataSourceLogic
    
    init(
        dataSource: NetworkDataSourceLogic
    ) {
        self.dataSource = dataSource
    }
}

extension NetworkRepositoryImplement: NetworkRepositoryLogic {
    func fetchData(endpoint: Endpoint) async throws -> Data {
        try await dataSource.fetchData(endpoint: endpoint)
    }
}
