import Foundation

/// Generates a static string for demo purposes.
public final class NativeTextGenerator {

  /// Returns a static string for demo purposes.
  public class func generateText() -> String {
    let className = NSStringFromClass(Self.self)
    let timestampMs = UInt64(Date().timeIntervalSince1970 * 1000)
    return """
      \(className)
      timestampMs=\(timestampMs)
    """
  }
  
}
