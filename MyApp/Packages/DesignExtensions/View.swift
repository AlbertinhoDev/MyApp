import SwiftUI

extension View {
    func autoFigmaScaled(referenceHeight: CGFloat = 844.0, referenceWidth: CGFloat = 390.0) -> some View {
        GeometryReader { proxy in
            let widthScale = proxy.size.width / referenceWidth
            let heightScale = proxy.size.height / referenceHeight
            self.figmaEnvironment(widthScale: widthScale, heightScale: heightScale)
        }
        .ignoresSafeArea(.all)
    }
}
