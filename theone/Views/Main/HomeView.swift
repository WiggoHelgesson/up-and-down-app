import SwiftUI

struct HomeView: View {
	@EnvironmentObject var store: WorkoutStore

	var body: some View {
		NavigationStack {
			List {
				Section(header: Text("Historik")) {
					if store.workouts.isEmpty {
						Text("Inga pass ännu. Starta ditt första!")
					} else {
						ForEach(store.workouts) { w in
							VStack(alignment: .leading, spacing: 4) {
								Text(w.activity.rawValue).font(.headline)
								Text("Distans: \(formatKm(w.totalDistanceMeters)) km · Tid: \(formatTime(w.elapsedSeconds))")
									.font(.subheadline)
							}
						}
					}
				}
			}
			.navigationTitle("Hem")
		}
	}

	private func formatTime(_ seconds: Int) -> String {
		let h = seconds / 3600
		let m = (seconds % 3600) / 60
		let s = seconds % 60
		if h > 0 { return String(format: "%d:%02d:%02d", h, m, s) }
		return String(format: "%d:%02d", m, s)
	}

	private func formatKm(_ meters: Double) -> String {
		String(format: "%.2f", meters / 1000)
	}
}

struct HomeView_Previews: PreviewProvider {
	static var previews: some View {
		HomeView().environmentObject(WorkoutStore())
	}
}


