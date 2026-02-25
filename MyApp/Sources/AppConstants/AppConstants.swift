// MARK: - Login Module Constants

enum Constants {
    enum LoginConstants: String {
        case onboardStatusDefaultsKey = "needToShowOnboard" /// UserDefaults key for onboarding visibility (Bool).
        
        case clientID = "Q7RrSIlCoo5T6P2SbOxBecNkI6zE6heO" /// Auth0 Client ID.
        case domain = "dev-4dw0bhfyujc13m0t.us.auth0.com" /// Auth0 domain.
        case bundleID = "Owner.MyApp" /// iOS app Bundle ID.
        
        case signup = "signup" /// Auth0 screen hint to open the signup screen.
        
        var value: String { self.rawValue }
    }
}

//test@test.com
//Test123_
