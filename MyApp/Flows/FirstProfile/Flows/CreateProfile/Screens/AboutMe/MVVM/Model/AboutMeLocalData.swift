extension FirstProfile.CreateProfile {
    struct AboutMeLocalData {
        private static let content = FirstProfile.CreateProfile.Content.AboutMe.self
        
        static func title(for section: FirstProfile.CreateProfile.AboutMeSection) -> String {
            switch section {
            case .smoking:
                return content.bumper
            case .educationLevel:
                return content.mileage
            case .children:
                return content.something
            case .drink:
                return content.drink
            case .pets:
                return content.pets
            case .interest:
                return content.interests
            case .language:
                return content.language
            }
        }
        
        static func options(for section: FirstProfile.CreateProfile.AboutMeSection) -> [String] {
            switch section {
            case .smoking:
                return content.bumperArr
            case .educationLevel:
                return content.mileageArr
            case .children:
                return content.somethingArr
            case .drink:
                return content.drinkArr
            case .pets:
                return content.petsArr
            case .interest:
                return content.interestsArr
            case .language:
                return content.languageArr
            }
        }
    }
}
