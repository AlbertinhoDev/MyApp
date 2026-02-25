import Combine
import CoreLocation
import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    @MainActor
    final class BaseInfoViewModel {
        private var profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic
        private var locationService: FirstProfile.LocationServiceLogic
        private let router: FirstProfile.CreateProfile.RoutingLogic
        
        private var cancellables = Set<AnyCancellable>()
        private var navigationTask: Task<Void, Never>?
        private var didNavigate = false
        
        @Published var currentPage: BaseInfoPage = .namePage
        @Published var isKeyboardVisible = false
        @Published var totalPages: Int = BaseInfoPage.allCases.count
        
        init(
            profileCreationDataService: FirstProfile.ProfileCreationDataServiceLogic,
            locationService: FirstProfile.LocationServiceLogic,
            router: FirstProfile.CreateProfile.RoutingLogic
        ) {
            self.profileCreationDataService = profileCreationDataService
            self.locationService = locationService
            self.router = router
        }
    }
}

extension FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModel: FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModelLogic {
    func commitAllToDraft(fullName: String, birthday: Date, race: FirstProfile.CreateProfile.BaseInfo.Race, statuses: Set<String>) {
        profileCreationDataService.draftProfile = FirstProfile.CreateProfile.BaseInfo.UserProfileModel(
            fullName: fullName,
            birthday: birthday,
            race: race,
            statuses: statuses
        )
    }
    
    func requestLocationAndRoute() {
        didNavigate = false
        locationService.requestAccessLocation()
        navigationTask?.cancel()
        
        navigationTask = Task { @MainActor in
            for await status in locationService.authorizationUpdates {
                guard status != .notDetermined else { continue }
                guard !didNavigate else { break }
                didNavigate = true
                handleLocationStatus(status)
                break
            }
        }
    }
    
    func goBack() {
        let previousRaw = currentPage.rawValue - 1
        guard let previousPage = FirstProfile.CreateProfile.BaseInfo.BaseInfoPage(rawValue: previousRaw) else { return }
        currentPage = previousPage
    }

    func goNext() {
        let nextRaw = currentPage.rawValue + 1
        guard let nextPage = FirstProfile.CreateProfile.BaseInfo.BaseInfoPage(rawValue: nextRaw) else { return }
        currentPage = nextPage
    }

    func updateKeyboardVisibility(_ isVisible: Bool) {
        isKeyboardVisible = isVisible
    }
}

extension FirstProfile.CreateProfile.BaseInfo.BaseInfoViewModel {
    
    
    @MainActor
    private func handleLocationStatus(_ status: CLAuthorizationStatus) {
        if status == .denied || status == .restricted {
            routeToRepeatGeolocationRequest()
        } else {
            router.nextScreen(screen: .aboutMe)
        }
    }

    @MainActor
    private func routeToRepeatGeolocationRequest() {
        router.nextScreen(screen: .repeatGeolocationRequest)
    }
}
