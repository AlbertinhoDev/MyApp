import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    protocol InterestsPageViewModelLogic: ObservableObject, ValidationLogic {
        var statuses: Set<String> { get }
        func chooseStatuses(label: String)
    }
}
