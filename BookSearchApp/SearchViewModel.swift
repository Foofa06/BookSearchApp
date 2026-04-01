//
//  SearchViewModel.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import Foundation
import SwiftUI
import Combine

class SearchViewModel: ObservableObject {
    
    @Published var query = ""
    @Published var books: [Book] = []
    @Published var isLoading = false
    @Published var errorMessage: String?

    let apiService = APIService()

    func searchBooks() {
        Task {
            isLoading = true
            
            do {
                books = try await apiService.searchBooks(query: query)
            } catch {
                errorMessage = error.localizedDescription
            }
            
            isLoading = false
        }
    }
}
