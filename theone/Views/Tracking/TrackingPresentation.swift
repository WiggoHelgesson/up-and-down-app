import SwiftUI

// A lightweight presenter that listens for presentTracking notifications and shows the TrackingView modally.
struct TrackingPresentation: ViewModifier {
	@EnvironmentObject var store: WorkoutStore
	@State private var item: ActivityType?

	func body(content: Content) -> some View {
		content
			.sheet(item: $item) { activity in
				TrackingView(viewModel: TrackingViewModel(activity: activity))
					.environmentObject(store)
			}
			.onReceive(NotificationCenter.default.publisher(for: .presentTracking)) { note in
				if let tuple = note.object as? (ActivityType, WorkoutStore) {
					self.item = tuple.0
				}
			}
	}
}

extension View {
	func trackingPresentation() -> some View { modifier(TrackingPresentation()) }
}


