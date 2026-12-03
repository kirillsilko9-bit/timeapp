import WidgetKit
import SwiftUI
import ActivityKit

@main
struct TimeWidgetBundle: WidgetBundle {
    var body: some Widget { TimeLiveActivity() }
}

struct ClockText: View {
    var body: some View {
        Text(Calendar.current.startOfDay(for: .now), style: .timer)
            .monospacedDigit()
    }
}

struct TimeLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: TimeAttributes.self) { _ in
            ClockText().font(.largeTitle).padding()
        } dynamicIsland: { _ in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) { ClockText().font(.title) }
            } compactLeading: {
                Image(systemName: "clock")
            } compactTrailing: {
                ClockText().frame(width: 58)
            } minimal: {
                Image(systemName: "clock")
            }
        }
    }
}
