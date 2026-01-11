//
//  Book.swift
//  FirstSwiftUIProject
//
//  Created by Abhijeet Kothavale on 16/12/25.
//

import Foundation

struct BookResponse: Decodable {
    let docs: [Book]
}

struct Book: Identifiable, Decodable {
    let key: String
    let title: String
    let author_name: [String]?
    let first_publish_year: Int?

    // IMPORTANT: Use key as id
    var id: String { key }
}


