final class RequestWhenInUseAuthorizationRepositoryImplement {
    private let dataSource: RequestWhenInUseAuthorizationDataSourceLogic
    
    init(
        dataSource: RequestWhenInUseAuthorizationDataSourceLogic
    ) {
        self.dataSource = dataSource
    }
}

extension RequestWhenInUseAuthorizationRepositoryImplement: RequestWhenInUseAuthorizationRepositoryLogic {
    func requestWhenInUseAuthorization() {
        dataSource.requestWhenInUseAuthorization()
    }
}
