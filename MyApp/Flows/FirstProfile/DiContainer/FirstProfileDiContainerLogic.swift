extension FirstProfile {
    protocol DiContainerLogic {
        var profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic { get }
        var locationService: FirstProfile.LocationServiceLogic { get }
    }
}

extension FirstProfile {
    final class DiContainer: FirstProfile.DiContainerLogic {
        var profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic
        var locationService: FirstProfile.LocationServiceLogic
        
        init(
            profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic = {
                MainActor.assumeIsolated { FirstProfile.ProfileCreationDataService() }
            }(),
            locationService: FirstProfile.LocationServiceLogic = FirstProfile.LocationService()
        ) {
            self.profileCreationDataService = profileCreationDataService
            self.locationService = locationService
        }
    }
}

