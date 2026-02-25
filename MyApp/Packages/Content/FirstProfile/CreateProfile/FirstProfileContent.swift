// MARK: - First Profile Create Profile Localization Content Base

import SwiftUI

extension FirstProfile.CreateProfile {
    enum Content {
        enum BaseInfoPage {
            static let logo: String = "Logo"
            static let nextButton: String = NSLocalizedString("firstProfile.nextButton", comment: "")
            static let arrowLeft: String = "arrow.left"
            
            enum NamePage {
                static let title: String = NSLocalizedString("firstProfile.baseInfo.namePage.title", comment: "")
                static let subTitle: String = NSLocalizedString("firstProfile.baseInfo.namePage.subTitle", comment: "")
                static let baseInfo: String = NSLocalizedString("firstProfile.baseInfo.namePage.baseInfo", comment: "")
                static let countSymbols: String = NSLocalizedString("firstProfile.baseInfo.namePage.countSymbols", comment: "")
                static let invalidName: String = NSLocalizedString("firstProfile.baseInfo.namePage.invalidName", comment: "")
            }
            
            enum BirthdayPage {
                static let title: String = NSLocalizedString("firstProfile.baseInfo.birthdayPage.title", comment: "")
                static let subTitle: String = NSLocalizedString("firstProfile.baseInfo.birthdayPage.subTitle", comment: "")
                static let placeholder: String = NSLocalizedString("firstProfile.baseInfo.birthdayPage.placeholder", comment: "")
                static let invalidDate: String = NSLocalizedString("firstProfile.baseInfo.birthdayPage.invalidDate", comment: "")
                static let minor: String = NSLocalizedString("firstProfile.baseInfo.birthdayPage.minor", comment: "")
            }
            
            enum RacePage {
                static let title: String = NSLocalizedString("firstProfile.baseInfo.racePage.title", comment: "")
                static let subTitle: String = NSLocalizedString("firstProfile.baseInfo.racePage.subTitle", comment: "")
                static let human: String = NSLocalizedString("firstProfile.baseInfo.racePage.human", comment: "")
                static let elf: String = NSLocalizedString("firstProfile.baseInfo.racePage.elf", comment: "")
                
                static let elfImage: String = "Elf"
                static let elfActiveImage: String = "ElfActive"
                static let humanImage: String = "Human"
                static let humanActiveImage: String = "HumanActive"
            }
            
            enum LookingForPage {
                static let title: String = NSLocalizedString("firstProfile.baseInfo.interestPage.title", comment: "")
                static let subTitle: String = NSLocalizedString("firstProfile.baseInfo.interestPage.subTitle", comment: "")
                static let labels: [String] = [
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest1", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest2", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest3", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest4", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest5", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest6", comment: ""),
                    NSLocalizedString("firstProfile.baseInfo.interestPage.interest7", comment: "")
                ]
            }
            
            enum LocationPage {
                static let logo: String = "Logo"
                static let request: String = NSLocalizedString("firstProfile.baseInfo.location.request", comment: "")
                static let allow: String = NSLocalizedString("firstProfile.baseInfo.location.allow", comment: "")
                static let dontAllow: String = NSLocalizedString("firstProfile.baseInfo.location.dontAllow", comment: "")
                static let description: String = NSLocalizedString("firstProfile.baseInfo.location.description", comment: "")
                static let error: String = NSLocalizedString("firstProfile.baseInfo.location.error", comment: "")
                static let cantProcced: String = "CantProcced"
            }
        }
        
        enum AboutMe {
            static let logo: String = "Logo"
            static let nextButton: String = NSLocalizedString("firstProfile.nextButton", comment: "")
            static let lifestyle: String = NSLocalizedString("firstProfile.aboutMe.lifestyle", comment: "")
            static let bumper: String = NSLocalizedString("firstProfile.aboutMe.bumper", comment: "")
            static let bumperArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.bumper.green", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.bumper.red", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.bumper.black", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.bumper.blue", comment: "")
            ]
            
            static let mileage: String = NSLocalizedString("firstProfile.aboutMe.mileage", comment: "")
            static let mileageArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage1k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage10k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage20k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage50k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage80k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage100k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage150k", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.mileage.mileage200k", comment: "")
            ]
            
            static let something: String = NSLocalizedString("firstProfile.aboutMe.something", comment: "")
            static let somethingArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.something.none", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something1", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something2", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something3", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something4", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something5", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something6", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.something.something7", comment: "")
            ]
            
            static let drink: String = NSLocalizedString("firstProfile.aboutMe.drink", comment: "")
            static let drinkArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.drink.never", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.drink.lessthanmonthly", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.drink.monthly", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.drink.weekly", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.drink.dailyOrAlmostDaily", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.drink.occasionally", comment: "")
            ]
            
            static let pets: String = NSLocalizedString("firstProfile.aboutMe.pets", comment: "")
            static let petsArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.pets.none", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.1Dog", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.2Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.3Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.4Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.5Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.6Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.7Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.8Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.9Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.10Dogs", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.pets.11Dogs", comment: "")
            ]
            
            static let interests: String = NSLocalizedString("firstProfile.aboutMe.interests", comment: "")
            static let interestsArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.interests.1", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.2", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.3", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.4", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.5", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.6", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.7", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.8", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.9", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.10", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.11", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.12", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.13", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.14", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.15", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.16", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.17", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.18", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.19", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.20", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.21", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.22", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.23", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.24", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.25", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.26", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.27", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.28", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.29", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.30", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.31", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.32", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.33", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.34", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.35", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.36", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.37", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.38", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.39", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.40", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.41", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.42", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.43", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.44", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.45", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.46", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.47", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.48", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.49", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.50", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.51", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.52", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.interests.53", comment: "")
            ]
            
            static let language: String = NSLocalizedString("firstProfile.aboutMe.language", comment: "")
            static let languageArr: [String] = [
                NSLocalizedString("firstProfile.aboutMe.language.russian", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.english", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.polish", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.spanish", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.italian", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.french", comment: ""),
                NSLocalizedString("firstProfile.aboutMe.language.portuguese", comment: "")
            ]
            static let languagesYouSpeak: String = NSLocalizedString("firstProfile.aboutMe.languagesYouSpeak", comment: "")
            
            static let aboutMe: String = NSLocalizedString("firstProfile.aboutMe.aboutMe", comment: "")
            static let addAboutMe: String = NSLocalizedString("firstProfile.aboutMe.addAboutMe", comment: "")
        }
    }
}
