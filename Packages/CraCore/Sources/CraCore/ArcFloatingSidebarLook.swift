import Foundation

/// Settings ▸ Tabs ▸ "Arc-style floating sidebar" (GitHub #1153, not in Arc's own settings): Arc draws the
/// sidebar that comes out over a hidden one as a panel of its own, darker than the page behind it. Cra's
/// blends into the page. The switch turns the darker fill on; off, the floating sidebar keeps the look it has.
public struct ArcFloatingSidebarLook: Equatable, Sendable {
    /// The black laid over the panel's fill, so it reads darker than the page it floats over.
    public var dim: Double
    /// The outline's width, in points (Arc's reads 1–1.5).
    public var borderWidth: Double
    /// The outline's alpha.
    public var borderOpacity: Double
    /// White (as Arc's is in dark mode) rather than black, which a light theme's panel takes.
    public var outlineWhite: Bool

    public init(dim: Double, borderWidth: Double, borderOpacity: Double, outlineWhite: Bool) {
        self.dim = dim
        self.borderWidth = borderWidth
        self.borderOpacity = borderOpacity
        self.outlineWhite = outlineWhite
    }

    /// Arc's floating panel on a dark theme: 38 % black over the sidebar's fill and a quiet 0.75 pt white hairline.
    public static let dark = ArcFloatingSidebarLook(dim: 0.38, borderWidth: 0.75, borderOpacity: 0.35, outlineWhite: true)
    /// The light theme's: still darker than the page, outlined in black.
    public static let light = ArcFloatingSidebarLook(dim: 0.18, borderWidth: 0.75, borderOpacity: 0.2, outlineWhite: false)

    /// The look for the setting, or nil while it is off (Cra's own look, as before).
    public static func look(enabled: Bool, dark: Bool) -> ArcFloatingSidebarLook? {
        guard enabled else { return nil }
        return dark ? .dark : .light
    }
}
