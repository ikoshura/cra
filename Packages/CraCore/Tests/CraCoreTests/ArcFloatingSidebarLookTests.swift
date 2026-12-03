import CraCore
import Foundation
import Testing

/// Settings ▸ Tabs ▸ "Arc-style floating sidebar" (GitHub #1153, not in Arc's own settings): the sidebar that
/// slides out over a hidden one is darker than the page behind it.
struct ArcFloatingSidebarLookTests {
    @Test(.bug("https://github.com/VictorKildahl/cra/issues/1153"))
    func theSwitchIsOffUntilItIsTurnedOn() {
        #expect(AppSettings().arcFloatingSidebar == false)
    }

    @Test(.bug("https://github.com/VictorKildahl/cra/issues/1153"))
    func offKeepsCrasLook() {
        #expect(ArcFloatingSidebarLook.look(enabled: false, dark: true) == nil)
        #expect(ArcFloatingSidebarLook.look(enabled: false, dark: false) == nil)
    }

    @Test(.bug("https://github.com/VictorKildahl/cra/issues/1153"))
    func aDarkThemeDarkensThePanelAndOutlinesItInWhite() throws {
        let dark = try #require(ArcFloatingSidebarLook.look(enabled: true, dark: true))
        #expect(dark.dim > 0, "a darker fill than the page behind it")
        #expect(dark.borderWidth > 0 && dark.borderWidth <= 1.5, "the outline is a hairline")
        #expect(dark.borderOpacity > 0, "and visible")
        #expect(dark.outlineWhite, "white-ish in dark mode")
    }

    @Test(.bug("https://github.com/VictorKildahl/cra/issues/1153"))
    func aLightThemeDarkensLessAndOutlinesInBlack() throws {
        let light = try #require(ArcFloatingSidebarLook.look(enabled: true, dark: false))
        #expect(light.dim > 0, "still darker than the page")
        #expect(light.dim < ArcFloatingSidebarLook.dark.dim)
        #expect(light.borderWidth > 0 && light.borderWidth <= 1.5, "and a hairline too")
        #expect(!light.outlineWhite)
    }

    @Test(.bug("https://github.com/VictorKildahl/cra/issues/1153"))
    func theSettingIsSavedAndOlderSettingsKeepTheSidebarAsItWas() throws {
        var settings = AppSettings()
        settings.arcFloatingSidebar = true
        let saved = try JSONDecoder().decode(AppSettings.self, from: JSONEncoder().encode(settings))
        #expect(saved.arcFloatingSidebar)

        let older = try JSONDecoder().decode(AppSettings.self, from: Data("{}".utf8))
        #expect(older.arcFloatingSidebar == false)
    }
}
