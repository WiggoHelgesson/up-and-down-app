import Foundation
import Combine

final class WorkoutStore: ObservableObject {
	@Published private(set) var workouts: [Workout] = []

	private let storageKey = "workouts_store_v1"

	init() {
		load()
	}

	func add(_ workout: Workout) {
		workouts.insert(workout, at: 0)
		save()
	}

	private func save() {
		let encoder = JSONEncoder()
		if let data = try? encoder.encode(workouts) {
			UserDefaults.standard.set(data, forKey: storageKey)
		}
	}

	private func load() {
		let decoder = JSONDecoder()
		if let data = UserDefaults.standard.data(forKey: storageKey),
		   let decoded = try? decoder.decode([Workout].self, from: data) {
			self.workouts = decoded
		}
	}
}


