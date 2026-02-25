import Foundation

final class LogoutUseCase {
    private let auth0: Auth0LogoutUseCaseLogic
    
    init(
        auth0: Auth0LogoutUseCaseLogic = LogoutUseCase.makeAuth0Manager()
    ) {
        self.auth0 = auth0
    }
}

extension LogoutUseCase: LogoutUseCaseLogic {
    func execute() async {
        await auth0.execute()
    }
}

extension LogoutUseCase {
    private static func makeAuth0Manager() -> Auth0LogoutUseCaseLogic {
        let dataSource = Auth0Manager()
        let repository: Auth0LogoutRepositoryLogic = Auth0RepositoryImplement(dataSource: dataSource)
        return (
            Auth0LogoutUseCaseImplement(repository: repository)
        )
    }
}
