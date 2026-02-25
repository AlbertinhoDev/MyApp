import CoreLocation
import Combine

extension FirstProfile {
    protocol LocationServiceLogic {
        func requestAccessLocation()
        var authorizationUpdates: any AsyncSequence<CLAuthorizationStatus, Never> { get }
    }
}
