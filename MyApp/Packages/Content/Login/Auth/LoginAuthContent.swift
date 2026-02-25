// MARK: - Authentication Localization Content Base

import SwiftUI

extension Login.Auth {
    enum Content {
        enum MainPage {
            static let title: String = NSLocalizedString("auth.mainPage.title", comment: "")
            static let subTitle1: String = NSLocalizedString("auth.mainPage.subTitle1", comment: "")
            static let subTitle2: String = NSLocalizedString("auth.mainPage.subTitle2", comment: "")
            static let info: [String] = [
                NSLocalizedString("auth.mainPage.info1", comment: ""),
                NSLocalizedString("auth.mainPage.info2", comment: ""),
                NSLocalizedString("auth.mainPage.info3", comment: ""),
                NSLocalizedString("auth.mainPage.info4", comment: "")
            ]
            static let buttonSignUp: String = NSLocalizedString("auth.mainPage.buttonSignUp", comment: "")
            static let buttonSignIn: String = NSLocalizedString("auth.mainPage.buttonSignIn", comment: "")
            static let logo: String = "Logo"
        }
    }
}
