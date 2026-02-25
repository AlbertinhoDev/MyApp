import Foundation

protocol ProfileStatusProviderLogic {
    var isProfileComplete: Bool { get }
}

protocol DecideInitialFlowUseCaseLogic {
    func execute() async -> AppFlows
}
