// MARK: - Login Auth Main DI Container Protocol

import Foundation

extension Login.Auth.Main {
    protocol DiContainerLogic {
        var auth0Service: Login.Auth.Main.Auth0ServiceLogic { get }
    }
}
