import Foundation

final class RequestLocationRepositoryImplement {
    private let dataSource: RequestLocationDataSourceLogic
    
    init(
        dataSource: RequestLocationDataSourceLogic
    ) {
        self.dataSource = dataSource
    }
}

extension RequestLocationRepositoryImplement: RequestLocationRepositoryLogic {
    func requestLocation() {
        dataSource.requestLocation()
    }
}


