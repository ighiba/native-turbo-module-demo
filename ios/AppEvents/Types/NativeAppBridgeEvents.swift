import Foundation

/// Protocol for events that can be emitted from the native part of the app.
@objc public protocol NativeAppBridgeEvents: AnyObject {
  /// Emits when the timer fires
  func emitOnTimerFired()
}
