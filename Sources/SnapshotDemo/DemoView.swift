import SwiftUI

public struct DemoView: View {
    public init() {}

    public var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "photo")
                .imageScale(.large)
                .foregroundStyle(.blue)

            Text("Snapshot Testing Demo")
                .font(.headline)

            Text("This view tests Swift Testing attachments")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}
