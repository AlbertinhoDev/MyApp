// MARK: - Core Location Manager
import Combine
import CoreLocation
import Foundation

@MainActor
final class CoreLocationManager: NSObject, ObservableObject {
    private let manager: CLLocationManager
    @Published private(set) var authorizationStatus: CLAuthorizationStatus
    private(set) var accuracyAuthorization: CLAccuracyAuthorization
    private(set) var lastLocation: CLLocation?
    private(set) var locationError: Error?
    private(set) var isUpdating = false
    
    init(
        manager: CLLocationManager = CLLocationManager(),
        desiredAccuracy: CLLocationAccuracy = kCLLocationAccuracyBest,
        distanceFilter: CLLocationDistance = kCLDistanceFilterNone
    ) {
        self.manager = manager
        self.authorizationStatus = manager.authorizationStatus
        if #available(iOS 14.0, *) {
            self.accuracyAuthorization = manager.accuracyAuthorization
        } else {
            self.accuracyAuthorization = .fullAccuracy
        }
        super.init()
        self.manager.delegate = self
        self.manager.desiredAccuracy = desiredAccuracy
        self.manager.distanceFilter = distanceFilter
    }
    
    var isAuthorized: Bool {
        switch authorizationStatus {
        case .authorizedAlways, .authorizedWhenInUse:
            return true
        default:
            return false
        }
    }
    
    var isDeniedOrRestricted: Bool {
        switch authorizationStatus {
        case .denied, .restricted:
            return true
        default:
            return false
        }
    }
}

extension CoreLocationManager: CLLocationManagerDelegate {
    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        updateAuthorizationState(from: manager)
    }

    func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
        updateAuthorizationState(from: manager)
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        lastLocation = locations.last
        locationError = nil
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        locationError = error
    }
}

extension CoreLocationManager {
    private func updateAuthorizationState(from manager: CLLocationManager) {
        authorizationStatus = manager.authorizationStatus
        if #available(iOS 14.0, *) {
            accuracyAuthorization = manager.accuracyAuthorization
        }
    }
}

extension CoreLocationManager: RequestWhenInUseAuthorizationDataSourceLogic {
    func requestWhenInUseAuthorization() {
        manager.requestWhenInUseAuthorization()
    }
}

extension CoreLocationManager: RequestLocationDataSourceLogic {
    func requestLocation() {
        locationError = nil
        manager.requestLocation()
    }
}

extension CoreLocationManager: StartUpdatingLocationDataSourceLogic {
    func startUpdatingLocation() {
        locationError = nil
        isUpdating = true
        manager.startUpdatingLocation()
    }
}

extension CoreLocationManager: StopUpdatingLocationDataSourceLogic {
    func stopUpdatingLocation() {
        isUpdating = false
        manager.stopUpdatingLocation()
    }
}
