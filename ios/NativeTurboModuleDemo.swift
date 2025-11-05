import Foundation

/// Generates a static string for demo purposes.
@objc
public final class NativeTextGenerator: NSObject {

  /// Returns a static string for demo purposes.
  @objc
  public class func generateText() -> NSString {
    let className = NSStringFromClass(Self.self)
    let timestampMs = UInt64(Date().timeIntervalSince1970 * 1000)
    return """
      \(className)
      timestampMs=\(timestampMs)
    """ as NSString
  }
}

@objc
public final class NativeTimer: NSObject {
  
  @objc
  public static let shared = NativeTimer()

  @objc
  public func scheduleTimer(seconds: Int) {
    cancelTimer()
    timer = Timer.scheduledTimer(withTimeInterval: TimeInterval(seconds), repeats: false) { [weak self] _ in
      self?.timer?.invalidate()
      self?.timer = nil
      print("Timer fired after \(seconds) seconds")
    }
  }
  
  private var timer: Timer?
  
  private func cancelTimer() {
    timer?.invalidate()
    timer = nil
  }
  
}
