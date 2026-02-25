import Foundation
import Combine

extension FirstProfile.CreateProfile.BaseInfo {
    @Observable
    final class BirthdayPageViewModel: FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModelLogic {
        var birthday: Date = Date() {
            didSet {
                validateDate()
            }
        }
        
        var hints: String = ""
        private let content = FirstProfile.CreateProfile.Content.BaseInfoPage.BirthdayPage.self
        var isValidate: Bool = false
    }
}

extension FirstProfile.CreateProfile.BaseInfo.BirthdayPageViewModel {
    private func validateDate() {
        let age = Calendar.current.dateComponents([.year], from: birthday, to: Date()).year ?? 0
        
        switch age {
        case 0...17:
            hints = content.minor
            isValidate = false
        default:
            hints = ""
            isValidate = true
        }
    }
}
