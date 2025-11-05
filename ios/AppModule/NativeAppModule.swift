import Foundation

/// Module for the native part of the app
@objc
public class NativeAppModule: NSObject {
  
  /// Generates a static string for demo purposes
  @objc
  public class func generateText() -> NSString {
    NativeTextGenerator.generateText() as NSString
  }
  
  /// Schedules a timer for the given number of seconds
  @objc
  public class func scheduleTimer(seconds: Double) {
    NativeTimer.shared.scheduleTimer(seconds: seconds)
  }
  
}
