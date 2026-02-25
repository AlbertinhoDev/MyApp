// MARK: - Login.Onboard.Presentation.DiContainer

extension Login.Onboard.Presentation {
    final class DiContainer: Login.Onboard.Presentation.DiContainerLogic {
        var userDefaultsService: Login.UserDefaultsServiceLogic
        
        init(
            userDefaultsService: Login.UserDefaultsServiceLogic = Login.UserDefaultsService()
        ) {
            self.userDefaultsService = userDefaultsService
        }
    }
}

