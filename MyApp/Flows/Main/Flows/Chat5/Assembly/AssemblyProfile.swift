//MARK: - View models assembly
import Foundation

extension Main.Chat5 {
    final class Assembly {
        static func createViewModel(router: Main.Chat5.RoutingLogic) -> Main.Chat5.Profile.ViewModelLogic {
            return Main.Chat5.Profile.ViewModel(router: router)
        }
        
        static func createViewModel(flowRouter: Main.OutputMainRoutingLogic) -> Main.Chat5.Settings.ViewModelLogic {
            return Main.Chat5.Settings.ViewModel(flowRouter: flowRouter)
        }
    }
}
