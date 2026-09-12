import CoreGraphics
import Foundation
let a = CommandLine.arguments
let pattern = a.count > 1 ? a[1].lowercased() : ""
guard let list = CGWindowListCopyWindowInfo([.optionOnScreenOnly, .excludeDesktopElements], kCGNullWindowID) as? [[String: Any]] else { exit(1) }
for wi in list {
  let owner = (wi[kCGWindowOwnerName as String] as? String ?? "")
  let name  = (wi[kCGWindowName as String] as? String ?? "")
  if owner.isEmpty { continue }
  if pattern.isEmpty || owner.lowercased().contains(pattern) || name.lowercased().contains(pattern) {
    let layer = wi[kCGWindowLayer as String] as? Int ?? -1
    let num = wi[kCGWindowNumber as String] as? Int ?? 0
    print("\(num)|\(layer)|\(owner)|\(name)")
  }
}
