import Foundation
import CoreLocation
import Combine

final class LocationTracker: NSObject, ObservableObject {
	@Published var coordinates: [CLLocation] = []
	@Published var totalDistanceMeters: Double = 0

	private let manager = CLLocationManager()
	private var lastLocation: CLLocation?

	override init() {
		super.init()
		manager.delegate = self
		manager.activityType = .fitness
		manager.desiredAccuracy = kCLLocationAccuracyBest
		manager.distanceFilter = 5
	}

	func requestAuthorization() {
		manager.requestWhenInUseAuthorization()
	}

	func start() {
		coordinates.removeAll()
		totalDistanceMeters = 0
		lastLocation = nil
		manager.startUpdatingLocation()
	}

	func pause() {
		manager.stopUpdatingLocation()
	}

	func resume() {
		manager.startUpdatingLocation()
	}

	func stop() {
		manager.stopUpdatingLocation()
	}
}

extension LocationTracker: CLLocationManagerDelegate {
	func locationManager(_ manager: CLLocationManager, didChangeAuthorization status: CLAuthorizationStatus) {
		// no-op; UI should react elsewhere if needed
	}

	func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
		for location in locations where location.horizontalAccuracy >= 0 {
			if let last = lastLocation {
				let delta = location.distance(from: last)
				if delta > 0.5 { // filter jitter
					totalDistanceMeters += delta
					coordinates.append(location)
					lastLocation = location
				}
			} else {
				coordinates.append(location)
				lastLocation = location
			}
		}
	}

	func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
		print("Location error: \(error)")
	}
}


