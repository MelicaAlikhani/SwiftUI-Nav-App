import SwiftUI

struct DetailView: View {
    let bookTitle: String

    var body: some View {
        VStack(spacing: 20) {
            Text(bookTitle)
                .font(.title)
                .multilineTextAlignment(.center)
                .padding()

            NavigationLink("View App Info") {
                InfoView()
            }
            .buttonStyle(.borderedProminent)
        }
        .navigationTitle("Book Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        DetailView(bookTitle: "1984")
    }
}
