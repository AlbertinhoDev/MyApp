import Foundation

protocol RequestLocationUseCaseImplementLogic {
    func execute()
}

final class RequestLocationUseCaseImplement {
    private let repository: RequestLocationRepositoryLogic
    
    init(
        repository: RequestLocationRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension RequestLocationUseCaseImplement: RequestLocationUseCaseImplementLogic {
    func execute() {
        repository.requestLocation()
    }
}
