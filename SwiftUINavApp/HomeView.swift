import SwiftUI

struct HomeView: View {
    let books = [
        "The Great Gatsby",
        "To Kill a Mockingbird",
        "1984",
        "Brave New World",
        "The Catcher in the Rye"
    ]

    var body: some View {
        List(books, id: \.self) { book in
            NavigationLink(book, value: book)
        }
        .navigationTitle("Book Library")
        .navigationDestination(for: String.self) { book in
            DetailView(bookTitle: book)
        }
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
}
