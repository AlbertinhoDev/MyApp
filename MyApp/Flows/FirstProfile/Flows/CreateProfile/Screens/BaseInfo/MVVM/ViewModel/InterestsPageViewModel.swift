import Foundation
import Combine

extension FirstProfile.CreateProfile.BaseInfo {
    @Observable
    final class InterestsPageViewModel: FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModelLogic {
        var isValidate: Bool = true
        var statuses: Set<String> = []
        private var statusesCount = 0
    }
}

extension FirstProfile.CreateProfile.BaseInfo.InterestsPageViewModel {
    func chooseStatuses(label: String) {
        if statuses.contains(label) {
            statusesCount -= 1
            self.statuses.remove(label)
        } else {
            if statusesCount < 3 {
                statusesCount += 1
                self.statuses.insert(label)
            }
        }
    }
}
