//MARK: - View models assembly
                                                         
import Foundation

extension Login.Onboard {
    final class Assembly {
        static func createViewModel(router: Login.Onboard.RoutingLogic) -> Login.Onboard.Greetings.ViewModelLogic {
            return Login.Onboard.Greetings.ViewModel(router: router)
        }
        
        static func createViewModel(flowRouter: Login.OutputOnboardRoutingLogic, diContainer: Login.Onboard.Presentation.DiContainerLogic) -> Login.Onboard.Presentation.ViewModel {
            return Login.Onboard.Presentation.ViewModel(
                flowRouter: flowRouter,
                userDefaultsService: diContainer.userDefaultsService
            )
        }
    }
}
