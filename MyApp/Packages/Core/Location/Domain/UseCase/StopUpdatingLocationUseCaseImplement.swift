import Foundation

protocol StopUpdatingLocationUseCaseImplementLogic {
    func execute()
}

final class StopUpdatingLocationUseCaseImplement {
    private let repository: StopUpdatingLocationRepositoryLogic
    
    init(
        repository: StopUpdatingLocationRepositoryLogic
    ) {
        self.repository = repository
    }
}

extension StopUpdatingLocationUseCaseImplement: StopUpdatingLocationUseCaseImplementLogic {
    func execute() {
        repository.stopUpdatingLocation()
    }
}
