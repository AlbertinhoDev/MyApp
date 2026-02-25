//MARK: - Listing of main flows

import Foundation

extension Main {
    enum Flows: CaseIterable, Hashable {
        case chat
        case chat2
        case chat3
        case chat4
        case chat5
        
        var icon: String {
            switch self {
            case .chat: return Content.TabIcons.firstTab
            case .chat2: return Content.TabIcons.secondTab
            case .chat3: return Content.TabIcons.thirdTab
            case .chat4: return Content.TabIcons.fourthTab
            case .chat5: return Content.TabIcons.fifthTab
            }
        }
        
        var order: Int {
            switch self {
            case .chat: return 0
            case .chat2: return 1
            case .chat3: return 2
            case .chat4: return 3
            case .chat5: return 4
            }
        }
        
        static var allCases: [Flows] {
            return [.chat, .chat2, .chat3, .chat4, .chat5]
        }
    }
}
