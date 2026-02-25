// MARK: - First Profile Module Root Flow

import Combine
import SwiftUI

extension FirstProfile {
    struct Flow: View {
        @Bindable var coordinator: FirstProfile.FlowCoordinator
        @StateObject private var createProfileRouter: Navigation.Router = .init()
        
        private let startScreen: FirstProfile.CreateProfile.Screens
        
        init(
            coordinator: FirstProfile.FlowCoordinator,
            startScreen: FirstProfile.CreateProfile.Screens = .baseInfo
        ) {
            self.coordinator = coordinator
            self.startScreen = startScreen
        }
    }
}

extension FirstProfile.Flow {
    var body: some View {
        switch coordinator.currentFlow {
        case .createProfile:
            FirstProfile.CreateProfile.Flow(
                coordinator: coordinator,
                router: createProfileRouter,
                startScreen: startScreen
            ).start()
        }
    }
}

