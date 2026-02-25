// MARK: - Login Auth Main ViewModel Protocol

import Combine

extension Login.Auth.Main {
    protocol ViewModelLogic: ObservableObject {
        var tappedTerms: Bool { get }
        var tappedPrivacy: Bool { get }
        var isLoading: Bool { get }
        
        func handleTermsTap()
        func handlePrivacyTap()
        func signUp()
        func signIn()
    }
}
