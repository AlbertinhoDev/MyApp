import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    protocol RacePageViewModelLogic: ObservableObject, ValidationLogic {
        var race: Race { get set }
    }
}
