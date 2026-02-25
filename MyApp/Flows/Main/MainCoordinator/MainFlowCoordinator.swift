//MARK: - Coordinator for main flow
import SwiftUI
import Combine

extension Main {
    @Observable
    @MainActor
    final class FlowCoordinator {
        var selectedTab: Main.Flows
        private weak var appCoordinator: AppCoordinator?
        
        init(
            selectedTab: Main.Flows = .chat5,
            appCoordinator: AppCoordinator?
        ) {
            self.selectedTab = selectedTab
            self.appCoordinator = appCoordinator
        }
    }
}

extension Main.FlowCoordinator {
    func logout() {
        appCoordinator?.showLoginFlow()
        Task {
            await appCoordinator?.cleanKeyChainStorage()
        }
    }
}
