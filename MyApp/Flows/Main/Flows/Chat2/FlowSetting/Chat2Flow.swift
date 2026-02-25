//MARK: - Find match flow
import Combine
import SwiftUI

extension Main.Chat2 {
    struct Flow<R: Navigation.RoutingLogic> {
        let startScreen: Main.Chat2.Screens
        @ObservedObject var router: R
        
        init(
            startScreen: Main.Chat2.Screens,
            router: R
        ) {
            self.startScreen = startScreen
            self.router = router
        }
    }
}

extension Main.Chat2.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Main.Chat2.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
}

extension Main.Chat2.Flow{
    @ViewBuilder
    private func makeScreen(for screen: Main.Chat2.Screens) -> some View {
        switch screen {
        case .chat2:
            Main.Chat2.Chat2.Chat2View()
        }
    }
}
