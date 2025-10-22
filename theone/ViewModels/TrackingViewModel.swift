import Foundation
import Combine
import CoreLocation

final class TrackingViewModel: ObservableObject {
	@Published var isRunning: Bool = false
	@Published var isPaused: Bool = false
	@Published var elapsedSeconds: Int = 0
	@Published var totalDistanceMeters: Double = 0
	@Published var routeCoordinates: [CLLocationCoordinate2D] = []

	private let tracker = LocationTracker()
	private var timer: AnyCancellable?
	private var cancellables: Set<AnyCancellable> = []

	let activity: ActivityType

	init(activity: ActivityType) {
		self.activity = activity
		bind()
	}

	private func bind() {
		tracker.$coordinates
			.sink { [weak self] locs in
				self?.routeCoordinates = locs.map { $0.coordinate }
			}
			.store(in: &cancellables)

		tracker.$totalDistanceMeters
			.assign(to: &$totalDistanceMeters)
	}

	func requestPermissions() {
		tracker.requestAuthorization()
	}

	func start() {
		isRunning = true
		isPaused = false
		elapsedSeconds = 0
		tracker.start()
		startTimer()
	}

	func pause() {
		guard isRunning else { return }
		isPaused = true
		tracker.pause()
		stopTimer()
	}

	func resume() {
		guard isRunning else { return }
		isPaused = false
		tracker.resume()
		startTimer()
	}

	func stop() -> Workout {
		isRunning = false
		isPaused = false
		tracker.stop()
		stopTimer()
		let workout = Workout(
			activity: activity,
			startDate: Date().addingTimeInterval(Double(-elapsedSeconds)),
			endDate: Date(),
			totalDistanceMeters: totalDistanceMeters,
			elapsedSeconds: elapsedSeconds,
			locations: routeCoordinates.map { CLLocationCoordinate2D.CodableCoordinate($0) }
		)
		return workout
	}

	private func startTimer() {
		timer?.cancel()
		timer = Timer.publish(every: 1, on: .main, in: .common)
			.autoconnect()
			.sink { [weak self] _ in
				self?.elapsedSeconds += 1
			}
	}

	private func stopTimer() {
		timer?.cancel()
		timer = nil
	}
}


