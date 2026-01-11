//
//  ContentView.swift
//  FirstSwiftUIProject
//
//  Created by Abhijeet Kothavale on 16/12/25.
//

import SwiftUI


struct BookListView: View {

    @StateObject private var viewModel = BookListViewModel()

    var body: some View {
        NavigationView {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading...")
                } else {
                    List(viewModel.books) { book in
                        NavigationLink {
                            BookDetailView(book: book)
                        } label: {
                            VStack(alignment: .leading) {
                                Text(book.title)
                                    .font(.headline)

                                Text(book.author_name?.first ?? "Unknown Author")
                                    .font(.subheadline)
                                    .foregroundColor(.gray)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Books")
        }
        .task {
            await viewModel.fetchBooks()
        }
    }
}

struct BookListView_Previews: PreviewProvider {
    static var previews: some View {
        BookListView()
    }
}
