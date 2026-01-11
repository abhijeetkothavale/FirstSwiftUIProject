//
//  BookDetailsView.swift
//  FirstSwiftUIProject
//
//  Created by Abhijeet Kothavale on 16/12/25.
//

import SwiftUI


struct BookDetailView: View {

    let book: Book

    var body: some View {
        VStack(spacing: 20) {
            Text(book.title)
                .font(.title)
                .bold()

            Text("Author: \(book.author_name?.first ?? "N/A")")
                .font(.headline)

            Text("Published Year: \(book.first_publish_year ?? 0)")
                .font(.subheadline)

            Spacer()
        }
        .padding()
        .navigationTitle("Details")
    }
}
