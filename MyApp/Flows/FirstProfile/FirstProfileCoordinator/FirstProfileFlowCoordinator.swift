// MARK: - First Profile Flow Coordinator

import Combine
import SwiftUI

extension FirstProfile {
    @Observable
    @MainActor
    final class FlowCoordinator {
        private weak var appCoordinator: AppCoordinator?
        var currentFlow: FirstProfile.Flows
        
        init(
            appCoordinator: AppCoordinator,
            currentFlow: FirstProfile.Flows
        ) {
            self.appCoordinator = appCoordinator
            self.currentFlow = currentFlow
        }
    }
}

extension FirstProfile.FlowCoordinator {
    func goToMainFlow() {
        appCoordinator?.showMainFlow()
    }
}
