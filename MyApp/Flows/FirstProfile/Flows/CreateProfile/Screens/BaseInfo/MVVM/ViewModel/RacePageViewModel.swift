import Combine
import SwiftUI

extension FirstProfile.CreateProfile.BaseInfo {
    @Observable
    final class RacePageViewModel: FirstProfile.CreateProfile.BaseInfo.RacePageViewModelLogic {
        var isValidate: Bool = false
        var race: FirstProfile.CreateProfile.BaseInfo.Race = .none {
            didSet {
                raceValidate()
            }
        }
    }
}

extension FirstProfile.CreateProfile.BaseInfo.RacePageViewModel {
    func raceValidate() {
        switch race {
        case .human, .elf:
            isValidate = true
        case .none:
            isValidate = false
        }
    }
}
