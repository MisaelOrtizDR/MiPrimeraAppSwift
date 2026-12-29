import SwiftUI

@main
struct MiPrimeraAppSwiftApp: App {
    @AppStorage("appTheme") private var appTheme: String = "system"
    @AppStorage("accentChoice") private var accentChoice: String = "blue"

    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(resolvedColorScheme)
                .tint(resolvedAccentColor)
        }
    }

    private var resolvedColorScheme: ColorScheme? {
        switch appTheme {
        case "light": return .light
        case "dark": return .dark
        default: return nil
        }
    }

    private var resolvedAccentColor: Color {
        switch accentChoice {
        case "purple": return .purple
        case "orange": return .orange
        case "green": return .green
        case "pink": return .pink
        default: return .blue
        }
    }
}
