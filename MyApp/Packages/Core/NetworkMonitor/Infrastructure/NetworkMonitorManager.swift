// MARK: - Network Monitor Manager

import Combine
import Foundation
import Network

@MainActor
@Observable
final class NetworkMonitorManager: ObservableObject {
    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "NetworkMonitorQueue")
    var isConnected = true
    
    init() {
        monitor.pathUpdateHandler = { [weak self] path in
            guard let self = self else { return }
            Task { @MainActor in
                self.isConnected = (path.status == .satisfied)
            }
        }
        
        monitor.start(queue: queue)
    }
    
    deinit {
        monitor.cancel()
    }
}

//MARK: - Description
