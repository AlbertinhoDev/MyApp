//MARK: - Greetings ViewModel control protocol

extension Login.Onboard.Greetings {
    protocol ViewModelLogic {
        func previousView()
        func nextScreen(screen: Login.Onboard.Screens)
    }
}
