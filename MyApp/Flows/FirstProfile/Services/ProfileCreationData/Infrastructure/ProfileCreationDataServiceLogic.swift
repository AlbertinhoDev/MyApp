import Foundation

extension FirstProfile {
    protocol ProfileCreationDataServiceLogic {
        var draftProfile: FirstProfile.CreateProfile.BaseInfo.UserProfileModel { get set }
    }
}
