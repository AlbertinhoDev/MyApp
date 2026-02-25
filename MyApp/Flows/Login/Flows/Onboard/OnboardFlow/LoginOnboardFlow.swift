//MARK: - Login.Onboard flow

import Combine
import SwiftUI

extension Login.Onboard {
    struct Flow<R: Navigation.RoutingLogic> {
        private var coordinator: Login.FlowCoordinator?
        @ObservedObject var router: R
        let startScreen: Login.Onboard.Screens
        private let diContainer: Login.Onboard.Presentation.DiContainerLogic
        
        init(
            coordinator: Login.FlowCoordinator?,
            startScreen: Login.Onboard.Screens,
            router: R,
            diContainer: Login.Onboard.Presentation.DiContainerLogic = Login.Onboard.Presentation.DiContainer()
        ) {
            self.coordinator = coordinator
            self.startScreen = startScreen
            self.router = router
            self.diContainer = diContainer
        }
    }
}
extension Login.Onboard.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Login.Onboard.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
        
    @ViewBuilder
    private func makeScreen(for screen: Login.Onboard.Screens) -> some View {
        switch screen {
        case .greetings:
            Login.Onboard.Greetings.GreetingsView (
                viewModel: Login.Onboard.Assembly.createViewModel(
                    router: self
                )
            )
            .navigationBarBackButtonHidden(true)
        case .description:
            Login.Onboard.Description.DescriptionView (
                viewModel: Login.Onboard.Assembly.createViewModel(
                    router: self
                )
            )
            .navigationBarBackButtonHidden(true)
        case .presentation:
            Login.Onboard.Presentation.PresentationView (
                viewModel: Login.Onboard.Assembly.createViewModel(
                    flowRouter: self,
                    diContainer: diContainer
                )
            )
            .navigationBarBackButtonHidden(true)
        }
    }
}

extension Login.Onboard.Flow: Login.Onboard.RoutingLogic {
    func nextScreen(screen: Login.Onboard.Screens) {
        router.push(screen)
    }
    
    func previousView() {
        router.pop()
    }
}

extension Login.Onboard.Flow: Login.OutputOnboardRoutingLogic {
    func showAuthorizationFlow() {
        coordinator?.goToAuth()
    }
}
