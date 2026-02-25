import Foundation
import Combine

extension FirstProfile.CreateProfile {
    final class AboutMeViewModel: ObservableObject, FirstProfile.CreateProfile.AboutMeViewModelLogic {
        @Published var items: [FirstProfile.CreateProfile.AboutMeModel] = []
        @Published var addAboutMe = ""
        private let router: FirstProfile.CreateProfile.RoutingLogic
        
        init(
            router: FirstProfile.CreateProfile.RoutingLogic
        ) {
            self.router = router
            makeTable()
        }
    }
}

extension FirstProfile.CreateProfile.AboutMeViewModel {
    func goToPreviousBaseInfoView() {
        router.previousView()
    }
}

extension FirstProfile.CreateProfile.AboutMeViewModel {
    private func makeTable() {
        items = FirstProfile.CreateProfile.AboutMeSection.allCases.map { section in
            FirstProfile.CreateProfile.AboutMeModel(
                section: section,
                title: FirstProfile.CreateProfile.AboutMeLocalData.title(for: section),
                options: FirstProfile.CreateProfile.AboutMeLocalData.options(for: section),
                selected: []
            )
        }
    }
}

