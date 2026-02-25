// MARK: - Login Auth Main DI Container

import Foundation

extension Login.Auth.Main {
    final class DiContainer: DiContainerLogic {
        var auth0Service: Login.Auth.Main.Auth0ServiceLogic
        
        init(
            auth0Service: Login.Auth.Main.Auth0ServiceLogic = Login.Auth.Main.Auth0Service()
        ) {
            self.auth0Service = auth0Service
        }
    }
}
