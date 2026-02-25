// MARK: - Login Module Root Flow

import Combine
import SwiftUI

extension Login {
    struct Flow: View {
        @Bindable var coordinator: Login.FlowCoordinator
        @StateObject private var onboardRouter: Navigation.Router = .init()
        @StateObject private var authRouter: Navigation.Router = .init()
    }
}

extension Login.Flow {
    var body: some View {
        Group {
            switch coordinator.currentFlow {
            case .onboard:
                Login.Onboard.Flow(
                    coordinator: coordinator,
                    startScreen: .greetings,
                    router: onboardRouter
                )
                .start()
            case .auth:
                Login.Auth.Flow(
                    coordinator: coordinator,
                    startScreen: .main,
                    router: authRouter,
                )
                .start()
            }
        }
    }
}
