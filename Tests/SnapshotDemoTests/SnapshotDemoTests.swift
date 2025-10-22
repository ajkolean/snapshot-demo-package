import Testing
import SnapshotTesting
import SwiftUI
@testable import SnapshotDemo

@MainActor
@Suite(.snapshots(record: .missing))
struct DemoViewSnapshotTests {

  @Test func demoViewBasicSnapshot() {
    let view = DemoView()

    // Record the reference snapshot
      assertSnapshot(of: view, as: .image(layout: .sizeThatFits), named: "demo-view", record: false)
  }

  @Test func demoViewWithChanges() {
    // Original view
      let originalView = DemoView()
          .background(Color.blue)

  assertSnapshot(of: originalView, as: .image(layout: .sizeThatFits), named: "demo-view-diff")

    // Modified view with different styling
    let modifiedView = DemoView()
      .background(Color.yellow)

    // This should fail and create 3 image attachments: reference, failure, difference
      assertSnapshot(of: modifiedView, as: .image(layout: .sizeThatFits), named: "demo-view-diff")
  }
}
