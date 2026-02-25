import Foundation

extension FirstProfile.CreateProfile {
    protocol AboutMeViewModelLogic: ObservableObject {
        func goToPreviousBaseInfoView()
        
        var items: [FirstProfile.CreateProfile.AboutMeModel] { get set }
        var addAboutMe: String { get set }
    }
}
