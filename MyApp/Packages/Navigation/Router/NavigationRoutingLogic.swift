//MARK: - Routing control protocol

import SwiftUI

extension Navigation {
    protocol RoutingLogic: ObservableObject, AnyObject {
        var path: NavigationPath { get set }
        func push<Screen: Hashable>(_ screen: Screen)
        func pop()
        func popToRoot()
    }
}
