// MARK: - Application Entry Point

import SwiftUI

@main
struct MyApp: App {
    @State private var appCoordinator = AppCoordinator()
    @StateObject private var networkMonitor = NetworkMonitorManager()
    
    var body: some Scene {
        WindowGroup {
            AppRootView(coordinator: appCoordinator)
                .overlay(alignment: .top) {
                    NetworkStatusBanner()
                        .environmentObject(networkMonitor)
                }
        }
    }
}

