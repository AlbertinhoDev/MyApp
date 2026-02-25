//MARK: - Setting the scaling factor for view elements

import SwiftUI

///Default width size for iPhone12
private struct FigmaWidthScaleKey: EnvironmentKey {
    static let defaultValue: CGFloat = 1.0
}

///Default height size for iPhone12
private struct FigmaHeightScaleKey: EnvironmentKey {
    static let defaultValue: CGFloat = 1.0
}

///Access variables from any view
extension EnvironmentValues {
    var figmaWidthScale: CGFloat {
        get { self[FigmaWidthScaleKey.self] }
        set { self[FigmaWidthScaleKey.self] = newValue }
    }
    
    var figmaHeightScale: CGFloat {
        get { self[FigmaHeightScaleKey.self] }
        set { self[FigmaHeightScaleKey.self] = newValue }
    }
}

///Frame modifier
struct FigmaFrame: ViewModifier {
    @Environment(\.figmaWidthScale) private var widthScale
    @Environment(\.figmaHeightScale) private var heightScale
    
    let width: CGFloat?
    let height: CGFloat?
    
    func body(content: Content) -> some View {
        content.frame(
            width: width.map { $0 * widthScale },
            height: height.map { $0 * heightScale }
        )
    }
}

///Font modifier
struct FigmaFont: ViewModifier {
    @Environment(\.figmaHeightScale) private var scale
    let size: CGFloat
    let style: Inter
    
    func body(content: Content) -> some View {
        let scaledSize = max(size * scale, 1)
        
        content.font(
            .customFont(style, fontSize: scaledSize)
        )
    }
}

///Padding modifier
struct FigmaPadding: ViewModifier {
    @Environment(\.figmaWidthScale) private var widthScale
    @Environment(\.figmaHeightScale) private var heightScale
    
    let edges: Edge.Set
    let figmaLength: CGFloat
    
    func body(content: Content) -> some View {
        let scaledLength = edges.isHorizontal ? figmaLength * widthScale : figmaLength * heightScale
        return content.padding(edges, scaledLength)
    }
}

private extension Edge.Set {
    var isHorizontal: Bool {
        contains(.leading) || contains(.trailing) || contains(.horizontal)
    }
}

///CornerRadius modifier
struct FigmaCornerRadius: ViewModifier {
    @Environment(\.figmaWidthScale) private var scale
    let radius: CGFloat
    
    func body(content: Content) -> some View {
        content.clipShape(RoundedRectangle(cornerRadius: radius * scale))
    }
}

///RoundedRectangle modifier
struct FigmaRoundedRectangleStroke: View {
    @Environment(\.figmaWidthScale) private var scale
    let radius: CGFloat
    let lineWidth: CGFloat
    var style: RoundedCornerStyle = .circular
    var color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: radius * scale, style: style)
            .stroke(color, lineWidth: lineWidth)
    }
}

struct FigmaRoundedRectangleFill: View {
    @Environment(\.figmaWidthScale) private var scale
    let radius: CGFloat
    var style: RoundedCornerStyle = .circular
    var color: Color

    var body: some View {
        RoundedRectangle(cornerRadius: radius * scale, style: style)
            .fill(color)
    }
}

///VStack modifier
struct FigmaVStack<Content: View>: View {
    @Environment(\.figmaHeightScale) private var scale
    let figmaSpacing: CGFloat
    let alignment: HorizontalAlignment
    let content: () -> Content

    init(
        alignment: HorizontalAlignment = .center,
        spacing: CGFloat,
        @ViewBuilder content: @escaping () -> Content
    ) {
        self.alignment = alignment
        self.figmaSpacing = spacing
        self.content = content
    }

    var body: some View {
        VStack(alignment: alignment, spacing: figmaSpacing * scale) {
            content()
        }
    }
}

///Installing extensions to view elements
extension View {
    func figmaEnvironment(widthScale: CGFloat, heightScale: CGFloat) -> some View {
        let safeWidthScale = max(widthScale, 0.01)
        let safeHeightScale = max(heightScale, 0.01)

        return self
            .environment(\.figmaWidthScale, safeWidthScale)
            .environment(\.figmaHeightScale, safeHeightScale)
    }
    
    func figmaFrame(width: CGFloat? = nil, height: CGFloat? = nil) -> some View {
        modifier(FigmaFrame(width: width, height: height))
    }
    
    func figmaFont(size: CGFloat, style: Inter = .regular) -> some View {
        modifier(FigmaFont(size: size, style: style))
    }
    
    func figmaCornerRadius(_ radius: CGFloat) -> some View {
        modifier(FigmaCornerRadius(radius: radius))
    }
}

extension View {
    func figmaPadding(_ figmaLength: CGFloat, edges: Edge.Set = .all) -> some View {
        self.modifier(FigmaPadding(edges: edges, figmaLength: figmaLength))
    }
    
    func figmaPadding(top: CGFloat) -> some View {
        figmaPadding(top, edges: .top)
    }
    
    func figmaPadding(bottom: CGFloat) -> some View {
        figmaPadding(bottom, edges: .bottom)
    }
    
    func figmaPadding(leading: CGFloat) -> some View {
        figmaPadding(leading, edges: .leading)
    }
    
    func figmaPadding(trailing: CGFloat) -> some View {
        figmaPadding(trailing, edges: .trailing)
    }
    
    func figmaPadding(horizontal: CGFloat) -> some View {
        figmaPadding(horizontal, edges: .horizontal)
    }
    
    func figmaPadding(vertical: CGFloat) -> some View {
        figmaPadding(vertical, edges: .vertical)
    }
}

