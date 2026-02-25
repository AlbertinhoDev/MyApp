//MARK: - NetworkRepositoryLogic

import Foundation

protocol NetworkRepositoryLogic {
    func fetchData(endpoint: Endpoint) async throws -> Data
}
