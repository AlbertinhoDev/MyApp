//MARK: - Near by flow
import Combine
import SwiftUI

extension Main.Chat4 {
    struct Flow<R: Navigation.RoutingLogic> {
        let startScreen: Main.Chat4.Screens
        @ObservedObject var router: R
        
        init(
            startScreen: Main.Chat4.Screens,
            router: R
        ) {
            self.startScreen = startScreen
            self.router = router
        }
    }
}

extension Main.Chat4.Flow: CoordinatorLogic {
    func start() -> some View {
        NavigationStack(path: $router.path) {
            makeScreen(for: startScreen)
                .navigationDestination(for: Main.Chat4.Screens.self) { screen in
                    self.makeScreen(for: screen)
                }
        }
    }
}

extension Main.Chat4.Flow{
    @ViewBuilder
    private func makeScreen(for screen: Main.Chat4.Screens) -> some View {
        switch screen {
        case .chat4:
            Main.Chat4.Chat4.Chat4View()
        }
    }
}
