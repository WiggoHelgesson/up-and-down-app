import Foundation
import CoreLocation

struct Workout: Identifiable, Codable {
	var id: UUID = UUID()
	var activity: ActivityType
	var startDate: Date
	var endDate: Date?
	var totalDistanceMeters: Double
	var elapsedSeconds: Int
	var locations: [CLLocationCoordinate2D.CodableCoordinate]
}

extension CLLocationCoordinate2D {
	struct CodableCoordinate: Codable {
		var latitude: Double
		var longitude: Double

		init(_ coord: CLLocationCoordinate2D) {
			self.latitude = coord.latitude
			self.longitude = coord.longitude
		}

		var coordinate: CLLocationCoordinate2D {
			CLLocationCoordinate2D(latitude: latitude, longitude: longitude)
		}
	}
}


