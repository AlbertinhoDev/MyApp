//MARK: - ViewModel

import Combine
import SwiftUI

extension Login.Onboard.Presentation {
    @Observable
    final class ViewModel {
        var currentPage: Int = 0
        private var flowRouter: Login.OutputOnboardRoutingLogic
        private let userDefaultsService: Login.UserDefaultsServiceLogic
        
        public let pages: [(
            image: String,
            text: String
        )] = [
            (Login.Onboard.Content.PresentationPage.images[0], Login.Onboard.Content.PresentationPage.titles[0]),
            (Login.Onboard.Content.PresentationPage.images[1], Login.Onboard.Content.PresentationPage.titles[1]),
            (Login.Onboard.Content.PresentationPage.images[2], Login.Onboard.Content.PresentationPage.titles[2]),
            (Login.Onboard.Content.PresentationPage.images[3], Login.Onboard.Content.PresentationPage.titles[3]),
            (Login.Onboard.Content.PresentationPage.images[4], Login.Onboard.Content.PresentationPage.titles[4])
        ]
        
        init(
            flowRouter: Login.OutputOnboardRoutingLogic,
            userDefaultsService: Login.UserDefaultsServiceLogic
        ) {
            self.flowRouter = flowRouter
            self.userDefaultsService = userDefaultsService
        }
    }
}

extension Login.Onboard.Presentation.ViewModel: Login.Onboard.Presentation.ViewModelLogic {
    func nextPage() {
        withAnimation(.easeInOut) {
            if currentPage < pages.count - 1 {
                currentPage += 1
            } else {
                skip()
            }
        }
    }
    
    func previousPage() {
        guard currentPage > 0 else { return }
        withAnimation(.easeInOut) {
            currentPage -= 1
        }
    }
        
    func skip() {
        flowRouter.showAuthorizationFlow()
        createOnboardStatus()
    }
    
    private func createOnboardStatus() {
        userDefaultsService.set(value: false, forKey: Constants.LoginConstants.onboardStatusDefaultsKey.value)
    }
}
