// MARK: - Auth0 Repository Implementation

final class Auth0RepositoryImplement<DataSource> {
    private let dataSource: DataSource
    
    init(
        dataSource: DataSource
    ) {
        self.dataSource = dataSource
    }
}

extension Auth0RepositoryImplement: Auth0GetRepositoryLogic where DataSource: Auth0TokenDataSourceLogic {
    func getCurrentSession() async throws -> AuthSession {
        try await dataSource.getCurrentSession()
    }
}

extension Auth0RepositoryImplement: Auth0LoginRepositoryLogic where DataSource: Auth0DataSourceLogic {
    func login(screenHint: String?) async throws -> AuthSession {
        try await dataSource.login(screenHint: screenHint)
    }
}
    
extension Auth0RepositoryImplement: Auth0LogoutRepositoryLogic where DataSource: Auth0DataSourceLogic {
    func logout() async {
        await dataSource.logout()
    }
}
