import Foundation

protocol RequestWhenInUseAuthorizationUseCaseImplementLogic {
    func execute()
}

final class RequestWhenInUseAuthorizationUseCaseImplement {
    private let repository: RequestWhenInUseAuthorizationRepositoryLogic
    
    init(
        repository: RequestWhenInUseAuthorizationRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension RequestWhenInUseAuthorizationUseCaseImplement: RequestWhenInUseAuthorizationUseCaseImplementLogic {
    func execute() {
        repository.requestWhenInUseAuthorization()
    }
}
