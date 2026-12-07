import SwiftUI

/// Registers the bottom tab bar with NativePHP. Called once at app start
/// (this package's `nativephp.json` `ios.init_function`).
func registerPTealBottomTabBar() {
    NativeTabPresentationRegistry.shared.register(identifier: PTealBottomTabBar.identifier) { context in
        AnyView(PTealBottomTabBar(context: context))
    }
}

/// A bottom tab bar with an icon over a label for each tab, used in place of
/// the system bar (which iPadOS shows as text only, at the top). NativePHP
/// hides the system bar, places this one along the bottom edge and hides it
/// while a screen is pushed; it owns selection, badges and navigation.
struct PTealBottomTabBar: View {
    static let identifier = "pteal79.bottom-tab-bar"

    let context: NativeTabPresentationContext

    private var activeColor: Color {
        Color(ptealHex: context.configuration.string("active_color")) ?? .accentColor
    }

    private var inactiveColor: Color {
        Color(ptealHex: context.configuration.string("inactive_color")) ?? .secondary
    }

    var body: some View {
        VStack(spacing: 0) {
            Divider()

            HStack(spacing: 0) {
                ForEach(context.tabs) { tab in
                    item(tab, selected: tab.id == context.selectedTabIdentifier)
                }
            }
            // Keep the tabs together on a wide iPad screen rather than spread edge to edge.
            .frame(maxWidth: 760)
            .frame(maxWidth: .infinity)
        }
        .background(.bar, ignoresSafeAreaEdges: .bottom)
    }

    private func item(_ tab: NativeTabDescriptor, selected: Bool) -> some View {
        Button {
            context.activate(tab.id)
        } label: {
            VStack(spacing: 4) {
                NativeTabIcon(tab.icon, pointSize: 24)
                    .symbolVariant(selected ? .fill : .none)
                    .frame(height: 28)
                    .overlay(alignment: .topTrailing) {
                        if let badge = tab.badge {
                            Text(badge)
                                .font(.caption2.weight(.bold))
                                .foregroundStyle(.white)
                                .padding(.horizontal, 5)
                                .frame(minWidth: 18, minHeight: 18)
                                .background(Capsule().fill(.red))
                                .offset(x: 12, y: -6)
                        } else if tab.showsNews {
                            Circle().fill(.red).frame(width: 8, height: 8).offset(x: 6, y: -2)
                        }
                    }

                Text(tab.label)
                    .font(.caption.weight(selected ? .semibold : .medium))
                    .lineLimit(1)
            }
            .foregroundStyle(selected ? activeColor : inactiveColor)
            .frame(maxWidth: .infinity)
            .padding(.top, 8)
            .padding(.bottom, 6)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(tab.accessibilityLabel)
        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
    }
}

extension Color {
    /// `#RRGGBB` or `#RRGGBBAA`; nil for anything else.
    init?(ptealHex hex: String?) {
        guard var value = hex?.trimmingCharacters(in: .whitespaces), !value.isEmpty else { return nil }
        if value.hasPrefix("#") { value.removeFirst() }
        guard value.count == 6 || value.count == 8, let number = UInt64(value, radix: 16) else { return nil }

        let hasAlpha = value.count == 8
        let red = Double((number >> (hasAlpha ? 24 : 16)) & 0xFF) / 255
        let green = Double((number >> (hasAlpha ? 16 : 8)) & 0xFF) / 255
        let blue = Double((number >> (hasAlpha ? 8 : 0)) & 0xFF) / 255
        let alpha = hasAlpha ? Double(number & 0xFF) / 255 : 1

        self.init(.sRGB, red: red, green: green, blue: blue, opacity: alpha)
    }
}
