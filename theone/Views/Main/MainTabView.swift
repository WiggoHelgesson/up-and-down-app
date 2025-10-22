import SwiftUI

struct MainTabView: View {
	@EnvironmentObject private var auth: AuthViewModel
	@StateObject private var store = WorkoutStore()
	@State private var showActivityPicker = false

	var body: some View {
		ZStack(alignment: .bottom) {
			TabView {
				HomeView().environmentObject(store)
					.tabItem { Label("Hem", systemImage: "house.fill") }

				RewardsView()
					.tabItem { Label("Belöningar", systemImage: "gift.fill") }

				MyPurchasesView()
					.tabItem { Label("Mina köp", systemImage: "bag.fill") }

				ProfileView()
					.tabItem { Label("Profil", systemImage: "person.fill") }
			}

			StartWorkoutButton(action: { showActivityPicker = true })
				.padding(.bottom, 32)
		}
		.sheet(isPresented: $showActivityPicker) {
			ActivityPickerView { activity in
				showActivityPicker = false
				TrackingCoordinator.presentTracking(activity: activity, store: store)
			}
		}
		.trackingPresentation()
	}
}

enum TrackingCoordinator {
	static func presentTracking(activity: ActivityType, store: WorkoutStore) {
		// Present using a new window scene or top-most controller.
		// For simplicity in SwiftUI previews, we post a notification that a view can observe.
		NotificationCenter.default.post(name: .presentTracking, object: (activity, store))
	}
}

extension Notification.Name {
	static let presentTracking = Notification.Name("presentTracking")
}

struct MainTabView_Previews: PreviewProvider {
	static var previews: some View {
		MainTabView().environmentObject(AuthViewModel())
	}
}


