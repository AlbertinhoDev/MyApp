import Foundation
import SwiftUI

extension FirstProfile.CreateProfile.Location {
    final class LocationViewModel {
        private let router: FirstProfile.CreateProfile.RoutingLogic
        
        init(
            router: FirstProfile.CreateProfile.RoutingLogic
        ) {
            self.router = router
        }
    }
}

extension FirstProfile.CreateProfile.Location.LocationViewModel: FirstProfile.CreateProfile.Location.LocationViewModelLogic {
    func openLocationSettings() {
        Task {
            if let url = URL(string: UIApplication.openSettingsURLString) {
                await UIApplication.shared.open(url)
            }
        }
    }
    
    func dontAllow() {
        router.nextScreen(screen: .warning)
    }
    
    func previousView() {
        router.previousView()
    }
}
