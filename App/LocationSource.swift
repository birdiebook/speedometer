import CoreLocation
import SpeedKit

/// The phone's GPS (BESLUT B3, B17): "When In Use"; the store decides how it runs (`GPSMode`, METOD M11), also in the
/// background, with iOS's blue location indicator.
/// Only a `GPSSample` leaves this class: speed, accuracies and the coordinates for the trail of the current trip,
/// which stays on the phone (BESLUT B16).
final class LocationSource: NSObject, CLLocationManagerDelegate {
    var onSample: ((GPSSample) -> Void)?
    var onAuthorizationChange: ((CLAuthorizationStatus) -> Void)?

    private let manager = CLLocationManager()
    /// Whether the store wants updates; an authorization change must not start them otherwise.
    private var wanted = false
    /// Whether updates run. A change between full and saving only sets accuracy and filter on the running updates,
    /// since a "When In Use" app cannot start them in the background.
    private var running = false

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyBest
        manager.activityType = .fitness
        manager.distanceFilter = kCLDistanceFilterNone
        manager.pausesLocationUpdatesAutomatically = false
        // BESLUT B17: the background flags are set only while the GPS runs (`beginUpdatesIfAllowed`), so that a
        // manager with the GPS off, or one made when iOS relaunches the app, never holds them.
    }

    var authorizationStatus: CLAuthorizationStatus { manager.authorizationStatus }

    /// METOD M11: full or saving accuracy, or off.
    func run(_ mode: GPSMode) {
        switch mode {
        case .off:
            stop()
        case .full:
            manager.desiredAccuracy = kCLLocationAccuracyBest
            manager.distanceFilter = kCLDistanceFilterNone
            start()
        case .saving:
            manager.desiredAccuracy = GPSPlan.savingAccuracy
            manager.distanceFilter = GPSPlan.savingDistanceFilter
            start()
        }
    }

    /// Asks for permission the first time, then starts updates once allowed.
    private func start() {
        wanted = true
        if manager.authorizationStatus == .notDetermined {
            manager.requestWhenInUseAuthorization()
        }
        beginUpdatesIfAllowed()
    }

    /// BESLUT B17: the GPS off and the background flags cleared, so that iOS lets go of its blue location indicator.
    private func stop() {
        wanted = false
        running = false
        manager.stopUpdatingLocation()
        manager.allowsBackgroundLocationUpdates = false
        manager.showsBackgroundLocationIndicator = false
    }

    /// BESLUT B17: updates started in the foreground go on in the background through `allowsBackgroundLocationUpdates`
    /// and `UIBackgroundModes: location` (project.yml), and end with the app. No `CLBackgroundActivitySession`: Apple
    /// describes it as a system-wide hold that outlives the app and can relaunch it, and with it the blue indicator
    /// stayed on after the app was closed in the app switcher (builds 6 and 7).
    private func beginUpdatesIfAllowed() {
        guard wanted, !running else { return }
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways:
            manager.allowsBackgroundLocationUpdates = true
            manager.showsBackgroundLocationIndicator = true
            manager.startUpdatingLocation()
            running = true
        default:
            break
        }
    }

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        onAuthorizationChange?(manager.authorizationStatus)
        switch manager.authorizationStatus {
        case .authorizedWhenInUse, .authorizedAlways: break
        default: running = false // iOS has stopped the updates
        }
        beginUpdatesIfAllowed()
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        for location in locations {
            #if DEBUG
            NSLog("LOC speed=%.2f speedAcc=%.2f hAcc=%.1f", location.speed, location.speedAccuracy, location.horizontalAccuracy)
            #endif
            // METOD M1: CLLocation reports negative values when the field is invalid.
            onSample?(GPSSample(
                time: location.timestamp.timeIntervalSinceReferenceDate,
                speed: location.speed,
                speedAccuracy: location.speedAccuracy,
                horizontalAccuracy: location.horizontalAccuracy,
                latitude: location.coordinate.latitude,
                longitude: location.coordinate.longitude
            ))
        }
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        // Nothing to do: with no valid sample the engine falls back to finding GPS (METOD M3).
    }
}
