// MARK: - Login Flow Transition Management Protocols

extension Login {
    protocol OutputOnboardRoutingLogic {
        func showAuthorizationFlow()
    }
    
    protocol OutputAuthRoutingLogic {
        func goToMainFlow()
    }
}
