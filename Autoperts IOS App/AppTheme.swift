import SwiftUI

struct AppTheme {
    struct Colors {
        static let orange = Color("BrandOrange")
        static let lightBackground = Color.white
        static let darkBackground = Color("BackgroundDark") 
        static let textPrimary = Color.primary
        static let textSecondary = Color.secondary
        static let fieldBackground = Color(.systemGray6)
        static let fieldBorder = Color.gray
    }

    struct Fonts {
        static let title = Font.system(size: 20, weight: .bold)
        static let body = Font.system(size: 16)
        static let caption = Font.system(size: 14)
    }

    struct Padding {
        static let standard: CGFloat = 12
        static let field: CGFloat = 10
    }

    struct Corners {
        static let radius: CGFloat = 8
    }
}

struct BrandButtonModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(.horizontal)
            .padding(.vertical, 6)
            .background(AppTheme.Colors.orange)
            .foregroundColor(.white)
            .cornerRadius(AppTheme.Corners.radius)
    }
}

extension View {
    func brandButtonStyle() -> some View {
        self.modifier(BrandButtonModifier())
    }
}

struct BrandFieldModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding(AppTheme.Padding.field)
            .background(AppTheme.Colors.fieldBackground)
            .cornerRadius(AppTheme.Corners.radius)
    }
}

extension View {
    func brandFieldStyle() -> some View {
        self.modifier(BrandFieldModifier())
    }
}
