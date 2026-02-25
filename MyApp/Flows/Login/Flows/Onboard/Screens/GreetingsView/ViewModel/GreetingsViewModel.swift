//MARK: - ViewModel

import Combine
import Foundation

extension Login.Onboard.Greetings {
    final class ViewModel {
        private let router: Login.Onboard.RoutingLogic
        
        init(
            router: Login.Onboard.RoutingLogic
        ) {
            self.router = router
        }
    }
}

extension Login.Onboard.Greetings.ViewModel: Login.Onboard.Greetings.ViewModelLogic {
    func nextScreen(screen: Login.Onboard.Screens) {
        router.nextScreen(screen: screen)
    }
    
    func previousView() {
        router.previousView()
    }
}
