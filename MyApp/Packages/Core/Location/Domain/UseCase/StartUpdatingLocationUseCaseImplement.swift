import Foundation

protocol StartUpdatingLocationUseCaseImplementLogic {
    func execute()
}

final class StartUpdatingLocationUseCaseImplement {
    private let repository: StartUpdatingLocationRepositoryLogic
    
    init(
        repository: StartUpdatingLocationRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension StartUpdatingLocationUseCaseImplement: StartUpdatingLocationUseCaseImplementLogic {
    func execute() {
        repository.startUpdatingLocation()
    }
}
