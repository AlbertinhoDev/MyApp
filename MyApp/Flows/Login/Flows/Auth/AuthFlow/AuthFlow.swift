// MARK: - Login Auth Coordinator Flow

import Combine
import SwiftUI

extension Login.Auth {
    struct Flow<R: Navigation.RoutingLogic> {
        private var coordinator: Login.FlowCoordinator?
        @ObservedObject var router: R
        let startScreen: Login.Auth.Screens
        private let diContainer: Login.Auth.Main.DiContainerLogic
        
        init(
            coordinator: Login.FlowCoordinator?,
            startScreen: Login.Auth.Screens,
            router: R,
            diContainer: Login.Auth.Main.DiContainerLogic = Login.Auth.Main.DiContainer()
        ) {
            self.coordinator = coordinator
            self.startScreen = startScreen
            self.router = router
            self.diContainer = diContainer
        }
    }
}
extension Login.Auth.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Login.Auth.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
        
    @ViewBuilder
    private func makeScreen(for screen: Login.Auth.Screens) -> some View {
        switch screen {
        case .main:
            Login.Auth.Main.MainView(
                viewModel: Login.Auth.Assembly.createViewModel(
                    router: self,
                    flowRouter: self,
                    authService: diContainer.auth0Service
                )
            )
            .navigationBarBackButtonHidden(true)
        case .terms:
            Login.Auth.Terms.TermsView()
        case .privacy:
            Login.Auth.Privacy.PrivacyView()
        }
    }
}

extension Login.Auth.Flow: Login.Auth.RoutingLogic {
    func showScreen(screen: Login.Auth.Screens) {
        router.push(screen)
    }
}

extension Login.Auth.Flow: Login.OutputAuthRoutingLogic {
    func goToMainFlow() {
        coordinator?.goToMainFlow()
    }
}
