import Foundation

extension FirstProfile.CreateProfile {
    struct AboutMeModel: Identifiable {
        let id = UUID()
        let section: AboutMeSection
        var title: String
        var options: [String]
        var selected: [String]
    }
    
    enum AboutMeSection: String, Identifiable, CaseIterable {
        case smoking, educationLevel, children, drink, pets, interest, language
        var id: String { rawValue }
    }
}

