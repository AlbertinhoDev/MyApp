import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    struct UserProfileModel {
        var fullName: String = ""
        var birthday: Date = Date()
        var race: FirstProfile.CreateProfile.BaseInfo.Race = .none
        var statuses: Set<String> = []
    }
}
