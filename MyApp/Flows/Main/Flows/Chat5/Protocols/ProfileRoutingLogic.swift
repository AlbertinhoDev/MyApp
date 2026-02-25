//MARK: - Profile flow transition management protocol
extension Main.Chat5 {
    protocol RoutingLogic {
        func nextScreen(screen: Main.Chat5.Screens)
    }
}
