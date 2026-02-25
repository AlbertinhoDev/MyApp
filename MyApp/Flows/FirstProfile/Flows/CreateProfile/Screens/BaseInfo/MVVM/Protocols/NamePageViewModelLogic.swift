import Combine

extension FirstProfile.CreateProfile.BaseInfo {
    protocol NamePageViewModelLogic: ObservableObject, ValidationLogic {
        var fullName: String { get set}
        var hints: String { get }
        func updateHints()
        func validateName()
        func validateButton()
    }
}
