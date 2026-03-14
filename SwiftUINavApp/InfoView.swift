import SwiftUI

struct InfoView: View {
    @Environment(\.dismiss) var dismiss

    var body: some View {
        VStack(spacing: 20) {
            Text("About This App")
                .font(.title2)
                .bold()

            Text("This app lets you browse a collection of classic books and view details about each one. Built with SwiftUI and NavigationStack.")
                .multilineTextAlignment(.center)
                .padding()
                .foregroundStyle(.secondary)

            Button("Go Back to Home") {
                dismiss()
            }
            .buttonStyle(.bordered)
        }
        .navigationTitle("App Info")
        .navigationBarTitleDisplayMode(.inline)
        .padding()
    }
}

#Preview {
    NavigationStack {
        InfoView()
    }
}
