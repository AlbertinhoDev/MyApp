// MARK: - Login Auth Main ViewModel Implementation
import Combine
import SwiftUI

extension Login.Auth.Main {
    @Observable
    final class ViewModel {
        var tappedTerms: Bool = false
        var tappedPrivacy: Bool = false
        var isLoading = false
        private let router: Login.Auth.RoutingLogic
        private let flowRouter: Login.OutputAuthRoutingLogic
        private let authService: Login.Auth.Main.Auth0ServiceLogic
        
        init(
            router: Login.Auth.RoutingLogic,
            flowRouter: Login.OutputAuthRoutingLogic,
            authService: Login.Auth.Main.Auth0ServiceLogic
        ){
            self.router = router
            self.flowRouter = flowRouter
            self.authService = authService
        }
    }
}

extension Login.Auth.Main.ViewModel: Login.Auth.Main.ViewModelLogic {
    func handleTermsTap() {
        triggerHaptic()
        showTerms()
        animatePress(isTerms: true)
    }
    
    func handlePrivacyTap() {
        triggerHaptic()
        showPrivacy()
        animatePress(isTerms: false)
    }
    
    func signUp() {
        showAuthView0(screenHint: Constants.LoginConstants.signup.rawValue)
    }
    
    func signIn() {
        showAuthView0(screenHint: nil)//Потом нужно раскомментировать
//        flowRouter.goToMainFlow()//Потом нужно удалить
    }
    
    @MainActor
    private func showAuthView0(screenHint: String?) {
        Task {
            isLoading = true
            defer { isLoading = false }
            let success = await authService.login(screenHint: screenHint)
            
            if success {
                flowRouter.goToMainFlow()
            }
        }
    }
    
    private func showTerms() {
        router.showScreen(screen: .terms)
    }
    
    private func showPrivacy() {
        router.showScreen(screen: .privacy)
    }
    
    private func animatePress(isTerms: Bool) {
        if isTerms {
            tappedTerms = true
        } else {
            tappedPrivacy = true
        }
            
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
            withAnimation(.easeOut(duration: 0.5)) {
                if isTerms {
                    self.tappedTerms = false
                } else {
                    self.tappedPrivacy = false
                }
            }
        }
    }
    
    ///Vibration
    private func triggerHaptic() {
        let impact = UIImpactFeedbackGenerator(style: .light)
        impact.impactOccurred()
    }
}
