import Foundation

/// Events that can be emitted from the native part of the app.
@objc
public final class NativeAppEvents: NSObject {

  /// The shared instance of the native app events.
  @objc
  public static let shared = NativeAppEvents()
  
  /// The bridge to the native part of the app.
  @objc
  public weak var bridge: NativeAppBridgeEvents?
  
}
