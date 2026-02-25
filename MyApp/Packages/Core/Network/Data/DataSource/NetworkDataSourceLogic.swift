//MARK: - NetworkDataSourceLogic

import Foundation

protocol NetworkDataSourceLogic {
    func fetchData(endpoint: Endpoint) async throws -> Data
}
