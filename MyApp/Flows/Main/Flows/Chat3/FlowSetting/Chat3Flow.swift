//MARK: - Likes flow
import Combine
import SwiftUI

extension Main.Chat3 {
    struct Flow<R: Navigation.RoutingLogic> {
        let startScreen: Main.Chat3.Screens
        @ObservedObject var router: R
        
        init(
            startScreen: Main.Chat3.Screens,
            router: R
        ) {
            self.startScreen = startScreen
            self.router = router
        }
    }
}

extension Main.Chat3.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Main.Chat3.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
}

extension Main.Chat3.Flow{
    @ViewBuilder
    private func makeScreen(for screen: Main.Chat3.Screens) -> some View {
        switch screen {
        case .chat3:
            Main.Chat3.Chat3.Chat3View()
        }
    }
}
