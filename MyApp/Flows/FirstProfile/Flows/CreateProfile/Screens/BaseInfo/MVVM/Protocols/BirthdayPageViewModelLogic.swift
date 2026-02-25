import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    protocol BirthdayPageViewModelLogic: ObservableObject, ValidationLogic {
        var birthday: Date { get set }
        var hints: String { get }
    }
}
