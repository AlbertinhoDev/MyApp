import Combine
import CoreLocation
import Foundation

extension FirstProfile {
    final class LocationService: FirstProfile.LocationServiceLogic {
        private let dataSource: CoreLocationManager
        private let requestWhenInUseAuthorization: RequestWhenInUseAuthorizationUseCaseImplementLogic?
        private var cancellables = Set<AnyCancellable>()
        @Published private var status: CLAuthorizationStatus = .notDetermined
        
        var authorizationStatusPublisher: AnyPublisher<CLAuthorizationStatus, Never> {
            $status.eraseToAnyPublisher()
        }
        
        var authorizationUpdates: any AsyncSequence<CLAuthorizationStatus, Never> {
            authorizationStatusPublisher.values
        }
        
        init() {
            let dataSource = CoreLocationManager()
            self.dataSource = dataSource
            let repositoryRequestWhenInUseAuthorization = RequestWhenInUseAuthorizationRepositoryImplement(dataSource: dataSource)
            requestWhenInUseAuthorization = RequestWhenInUseAuthorizationUseCaseImplement(repository: repositoryRequestWhenInUseAuthorization)
            
            dataSource.$authorizationStatus
                .sink { [weak self] status in
                    self?.status = status
                }
                .store(in: &cancellables)
        }
    }
}

extension FirstProfile.LocationService {
    func requestAccessLocation() {
        requestWhenInUseAuthorization?.execute()
    }
}
