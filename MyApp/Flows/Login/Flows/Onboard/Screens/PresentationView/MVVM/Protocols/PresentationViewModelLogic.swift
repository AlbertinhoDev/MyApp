//MARK: - Presentation ViewModel control protocol

import Combine
import SwiftUI

extension Login.Onboard.Presentation {
    protocol ViewModelLogic: ObservableObject {
        var currentPage: Int { get set }
        var pages: [(image: String, text: String)] { get }
        
        func nextPage()
        func previousPage()
        func skip()
    }
}
