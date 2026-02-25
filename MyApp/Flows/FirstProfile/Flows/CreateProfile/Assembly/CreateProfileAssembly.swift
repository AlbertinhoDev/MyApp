import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    final class Assembly {
        lazy var namePageVM = FirstProfile.CreateProfile.BaseInfo.NamePageViewModel()
        lazy var birthdayPageVM = FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModel()
        lazy var racePageVM = FirstProfile.CreateProfile.BaseInfo.RacePageViewModel()
        lazy var interestsPageVM = FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModel()
        
        func makeBaseInfoViewModel(
            profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic,
            locationService: FirstProfile.LocationServiceLogic,
            router: FirstProfile.CreateProfile.RoutingLogic
        ) -> FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModel {
            FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModel(
                profileCreationDataService: profileCreationDataService,
                locationService: locationService,
                router: router
            )
        }
    }
}

extension FirstProfile.CreateProfile.Location {
    final class Assembly {
        func makeLocationViewModel(router: FirstProfile.CreateProfile.RoutingLogic) -> FirstProfile.CreateProfile.Location.LocationViewModelLogic {
            let viewModel = FirstProfile.CreateProfile.Location.LocationViewModel(router: router)
            return viewModel
        }
    }
}

extension FirstProfile.CreateProfile.AboutMe {
    final class Assembly {
        func makeAboutMeViewModel(router: FirstProfile.CreateProfile.RoutingLogic) -> FirstProfile.CreateProfile.AboutMeViewModel {
            let viewModel = FirstProfile.CreateProfile.AboutMeViewModel(router: router)
            return viewModel
        }
    }
}
