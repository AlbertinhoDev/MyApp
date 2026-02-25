//MARK: - Profile flow
import Combine
import SwiftUI

extension Main.Chat5 {
    struct Flow<R: Navigation.RoutingLogic> {
        let startScreen: Main.Chat5.Screens
        @ObservedObject var router: R
        private var coordinator: Main.FlowCoordinator?
        
        init(
            startScreen: Main.Chat5.Screens,
            router: R,
            coordinator: Main.FlowCoordinator?
        ) {
            self.startScreen = startScreen
            self.router = router
            self.coordinator = coordinator
        }
    }
}

extension Main.Chat5.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Main.Chat5.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
}

extension Main.Chat5.Flow {
    @ViewBuilder
    private func makeScreen(for screen: Main.Chat5.Screens) -> some View {
        switch screen {
        case .profile:
            Main.Chat5.Profile.ProfileView(
                viewModel: Main.Chat5.Assembly.createViewModel(
                    router: self
                )
            )
        case .settings:
            Main.Chat5.Settings.SettingsView(
                viewModel: Main.Chat5.Assembly.createViewModel(
                    flowRouter: self
                )
            )
        }
    }
}

extension Main.Chat5.Flow: Main.Chat5.RoutingLogic {
    func nextScreen(screen: Main.Chat5.Screens) {
        router.push(screen)
    }
}
extension Main.Chat5.Flow: Main.OutputMainRoutingLogic {
    func logout() {
        coordinator?.logout()
    }
}
