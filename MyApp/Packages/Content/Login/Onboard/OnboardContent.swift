// MARK: - Onboarding Localization Content Base

import SwiftUI

extension Login.Onboard {
    enum Content {
        enum GreetingsPage {
            static let title: String = NSLocalizedString("onboard.greetingsPage.title", comment: "")
            static let buttonTitle: String = NSLocalizedString("onboard.greetingsPage.buttonTitle", comment: "")
            static let logo: String = "Logo"
        }
        
        enum DescriptionPage {
            static let logo: String = "Logo"
            static let drops: [String] = [
                "Drop.1",
                "Drop.2",
                "Drop.3"
            ]
            static let arrowLeft: String = "arrow.left"
            static let buttonNext: String = NSLocalizedString("onboard.descAndPresPages.buttonNext", comment: "")
            static let descriptions: [String] = [
                NSLocalizedString("onboard.descriptionPage.desc1", comment: ""),
                NSLocalizedString("onboard.descriptionPage.desc2", comment: ""),
                NSLocalizedString("onboard.descriptionPage.desc3", comment: ""),
                NSLocalizedString("onboard.descriptionPage.desc4", comment: ""),
                NSLocalizedString("onboard.descriptionPage.desc5", comment: "")
            ]
        }
        
        enum PresentationPage {
            static let logo: String = "Logo"
            static let images: [String] = [
                "Pic.1.Yoga",
                "Pic.2.Hands",
                "Pic.3.Girl",
                "Pic.4.Girl&Book",
                "Pic.5.Thoughts"
            ]
            static let titles: [String] = [
                NSLocalizedString("onboard.presentationPage1.title", comment: ""),
                NSLocalizedString("onboard.presentationPage2.title", comment: ""),
                NSLocalizedString("onboard.presentationPage3.title", comment: ""),
                NSLocalizedString("onboard.presentationPage4.title", comment: ""),
                NSLocalizedString("onboard.presentationPage5.title", comment: "")
            ]
            static let buttonNext: String = NSLocalizedString("onboard.descAndPresPages.buttonNext", comment: "")
            static let buttonSkip: String = NSLocalizedString("onboard.presentationPages.buttonSkip", comment: "")
        }
    }
}

