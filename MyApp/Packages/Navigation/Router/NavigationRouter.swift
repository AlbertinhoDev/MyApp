//MARK: - Router class for managing transitions between views

import SwiftUI
import Combine

enum Navigation {}

extension Navigation {
    @Observable
    final class Router: Navigation.RoutingLogic {
        var path: NavigationPath
        
        init(path: NavigationPath = NavigationPath()) {
            self.path = path
        }
        
        func push<Screen: Hashable>(_ screen: Screen) {
            path.append(screen)
        }
        
        func pop() {
            guard !path.isEmpty else { return }
            path.removeLast()
        }
        
        func popToRoot() {
            path = NavigationPath()
        }
    }
}
