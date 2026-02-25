//MARK: - Fonts for App

import SwiftUI

enum Inter: String {
    case medium = "Inter-Medium"
    case regular = "Inter-Regular"
    case semiBold = "Inter-SemiBold"
}

extension Font {
    static func customFont(_ font: Inter, fontSize: CGFloat) -> Font {
        custom(font.rawValue, size: fontSize)
    }
}
