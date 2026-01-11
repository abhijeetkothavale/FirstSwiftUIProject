//
//  BookListViewModel.swift
//  FirstSwiftUIProject
//
//  Created by Abhijeet Kothavale on 16/12/25.
//

import Foundation

@MainActor
class BookListViewModel: ObservableObject{
    
    @Published var books:[Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    func fetchBooks() async{
        isLoading = true
        
        let urlString = "https://openlibrary.org/search.json?q=swift"
        
        guard let url = URL(string: urlString) else { return }
        do{
            let (data,_) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(BookResponse.self, from: data)
            self.books = response.docs
        }catch{
            errorMessage = error.localizedDescription
        }
        isLoading = false
        
    }
    
}
