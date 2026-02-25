import Foundation

final class DecideInitialFlowUseCase {
    private let auth0: Auth0GetUseCaseLogic
    private let profileStatusProvider: ProfileStatusProviderLogic
    
    init(
        auth0: Auth0GetUseCaseLogic = DecideInitialFlowUseCase.makeAuth0Manager(),
        profileStatusProvider: ProfileStatusProviderLogic = ProfileStatusProvider()
    ) {
        self.auth0 = auth0
        self.profileStatusProvider = profileStatusProvider
    }
}

extension DecideInitialFlowUseCase: DecideInitialFlowUseCaseLogic {
    func execute() async -> AppFlows {
        guard await isUserAuthenticated() else {
            return .login
        }
        
        let isComplete = profileStatusProvider.isProfileComplete
        return isComplete ? .main : .firstProfile
    }
}

extension DecideInitialFlowUseCase {
    private static func makeAuth0Manager() -> Auth0GetUseCaseLogic {
        let dataSource = Auth0TokenManager()
        let repository: Auth0GetRepositoryLogic = Auth0RepositoryImplement(dataSource: dataSource)
        return (
            Auth0GetUseCaseImplement(repository: repository)
        )
    }
    
    private func isUserAuthenticated() async -> Bool {
        do {
            _ = try await auth0.execute()
            return true
        } catch {
            return false
        }
    }
}

final class ProfileStatusProvider: ProfileStatusProviderLogic {
    var isProfileComplete: Bool {
        // TODO: достать из UserDefaults/DB
        return false
    }
}
