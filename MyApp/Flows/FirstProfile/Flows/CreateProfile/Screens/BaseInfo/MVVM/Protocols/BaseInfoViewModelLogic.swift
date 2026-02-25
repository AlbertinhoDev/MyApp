import Foundation

extension FirstProfile.CreateProfile.BaseInfo {
    protocol BaseInfoViewModelLogic: ObservableObject {
        func commitAllToDraft(fullName: String, birthday: Date, race: FirstProfile.CreateProfile.BaseInfo.Race, statuses: Set<String>)
        func requestLocationAndRoute()
        func goBack()
        func goNext()
        func updateKeyboardVisibility(_ isVisible: Bool)
        
        var currentPage: BaseInfoPage { get set }
        var isKeyboardVisible: Bool { get set }
        var totalPages: Int { get }
    }
}


