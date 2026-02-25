import Foundation

extension FirstProfile {
    @Observable
    @MainActor
    final class ProfileCreationDataService: ProfileCreationDataServiceLogic {
        public var draftProfile = FirstProfile.CreateProfile.BaseInfo.UserProfileModel()
    }
}
