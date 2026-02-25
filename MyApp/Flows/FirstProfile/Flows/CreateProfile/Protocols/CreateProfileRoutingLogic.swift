extension FirstProfile.CreateProfile {
    protocol RoutingLogic {
        func nextScreen(screen: FirstProfile.CreateProfile.Screens)
        func previousView()
    }
}
