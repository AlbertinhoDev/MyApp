// MARK: - Login Flow Coordinator

import Combine
import SwiftUI

extension Login {
    @Observable
    @MainActor
    final class FlowCoordinator {
        private weak var appCoordinator: AppCoordinator?
        var currentFlow: Login.Flows
        
        init(
            currentFlow: Login.Flows,
            appCoordinator: AppCoordinator?
        ) {
            self.currentFlow = currentFlow
            self.appCoordinator = appCoordinator
        }
    }
}

extension Login.FlowCoordinator {
    func goToAuth() {
        withAnimation {
            currentFlow = .auth
        }
    }
    
    func goToMainFlow() {
        appCoordinator?.showMainOrFirstProfileFlow()
    }
}
