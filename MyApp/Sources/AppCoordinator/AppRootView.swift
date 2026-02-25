// MARK: - Application Root View Structure

import SwiftUI

struct AppRootView: View {
    private var coordinator: AppCoordinator
    
    init(
        coordinator: AppCoordinator
    ) {
        self.coordinator = coordinator
    }
}

extension AppRootView {
    var body: some View {
        coordinator.start()
    }
}
