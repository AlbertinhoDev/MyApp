// MARK: - Coordinator Launch Protocol

import SwiftUI

protocol CoordinatorLogic {
    associatedtype someView: View
    @ViewBuilder func start() -> someView
}
