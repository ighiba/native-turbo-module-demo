import Foundation

/// Helper for scheduling a timer for the native part of the app
public final class NativeTimer: NSObject {
  
  /// The shared instance of the native timer.
  public static let shared = NativeTimer()
  
  /// Schedules a timer for the given number of seconds
  public func scheduleTimer(seconds: Double) {
    DispatchQueue.main.async { [weak self] in
      self?.timer?.invalidate()
      self?.timer = Timer.scheduledTimer(withTimeInterval: seconds, repeats: false) { _ in
        self?.bridge?.emitOnTimerFired()
      }
    }
  }
  
  /// The timer instance.
  private var timer: Timer?
  
  /// The bridge to the native part of the app.
  private var bridge: NativeAppBridgeEvents? {
    NativeAppEvents.shared.bridge
  }
  
}
