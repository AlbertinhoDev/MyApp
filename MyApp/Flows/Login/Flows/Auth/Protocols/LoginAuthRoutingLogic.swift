// MARK: - Auth Flow Transition Management Protocol

extension Login.Auth {
    protocol RoutingLogic {
        func showScreen(screen: Login.Auth.Screens)
    }
}
