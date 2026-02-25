// MARK: - Auth0 Service Implementation

import Foundation

extension Login.Auth.Main {
    final class Auth0Service {
        private var auth0ServiceLogin: Auth0LoginUseCaseLogic?
        private var auth0ServiceLogout: Auth0LogoutUseCaseLogic?
        
        init() {
            let dataSource = Auth0Manager()
            let repository = Auth0RepositoryImplement(dataSource: dataSource)
            auth0ServiceLogin = Auth0LoginUseCaseImplement(repository: repository)
            auth0ServiceLogout = Auth0LogoutUseCaseImplement(repository: repository)
        }
    }
}

extension Login.Auth.Main.Auth0Service: Login.Auth.Main.Auth0ServiceLogic {
    func login(screenHint: String?) async -> Bool {
        do {
            let _ = try await auth0ServiceLogin?.execute(screenHint: screenHint)
            return true
        } catch {
            return false
        }
    }
    
    func logout() async {
        await auth0ServiceLogout?.execute()
    }
}
