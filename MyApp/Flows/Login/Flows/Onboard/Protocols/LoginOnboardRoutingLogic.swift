//MARK: - Onboard flow transition management protocol

extension Login.Onboard {
    protocol RoutingLogic {
        func nextScreen(screen: Login.Onboard.Screens)
        func previousView()
    }
}
