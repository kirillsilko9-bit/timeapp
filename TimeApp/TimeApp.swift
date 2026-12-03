import SwiftUI
import ActivityKit

@main
struct TimeApp: App {
    var body: some Scene { WindowGroup { ContentView() } }
}

struct ContentView: View {
    @State private var activity: Activity<TimeAttributes>?

    var body: some View {
        VStack(spacing: 24) {
            Button("Показать время") { start() }
            Button("Остановить") { stop() }
        }
        .font(.title2)
    }

    func start() {
        guard ActivityAuthorizationInfo().areActivitiesEnabled else { return }
        let content = ActivityContent(state: TimeAttributes.ContentState(), staleDate: nil)
        activity = try? Activity.request(attributes: TimeAttributes(), content: content)
    }

    func stop() {
        Task { await activity?.end(nil, dismissalPolicy: .immediate) }
    }
}
