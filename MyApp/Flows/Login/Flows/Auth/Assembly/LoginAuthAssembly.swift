// MARK: - Login Auth View Models Assembly

import Foundation

extension Login.Auth {
    final class Assembly {
        static func createViewModel(router: Login.Auth.RoutingLogic, flowRouter: Login.OutputAuthRoutingLogic, authService: Login.Auth.Main.Auth0ServiceLogic) -> Login.Auth.Main.ViewModel {
            return Login.Auth.Main.ViewModel(
                router: router,
                flowRouter: flowRouter,
                authService: authService
            )
        }
    }
}

