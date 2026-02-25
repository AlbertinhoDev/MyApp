import Foundation

extension FirstProfile.CreateProfile.Location {
    protocol LocationViewModelLogic {
        func openLocationSettings()
        func dontAllow()
        func previousView ()
    }
}
