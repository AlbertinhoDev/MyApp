// MARK: - Login.Onboard.Presentation.DiContainerLogic

extension Login.Onboard.Presentation {
    protocol DiContainerLogic {
        var userDefaultsService: Login.UserDefaultsServiceLogic { get }
    }
}

