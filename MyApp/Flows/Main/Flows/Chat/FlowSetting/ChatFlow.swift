//MARK: - Chat flow
import Combine
import SwiftUI

extension Main.Chat {
    struct Flow<R: Navigation.RoutingLogic> {
        let startScreen: Main.Chat.Screens
        @ObservedObject var router: R
        
        init(
            startScreen: Main.Chat.Screens,
            router: R
        ) {
            self.startScreen = startScreen
            self.router = router
        }
    }
}

extension Main.Chat.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Main.Chat.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
}

extension Main.Chat.Flow {
    @ViewBuilder
    private func makeScreen(for screen: Main.Chat.Screens) -> some View {
        switch screen {
        case .chat:
            Main.Chat.Chat.ChatView()
        }
    }
}
