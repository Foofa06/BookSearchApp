//
//  SearchView.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import SwiftUI
 
struct SearchView: View {
 
    @StateObject var viewModel = SearchViewModel()
    @ObservedObject var favoritesVM: FavoritesViewModel
 
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Search books...", text: $viewModel.query)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
 
                    Button("Search") {
                        viewModel.searchBooks()
                    }
                    .disabled(viewModel.query.isEmpty)
 
                    if viewModel.books.isEmpty {
                        Text("No results found")
                            .foregroundColor(.gray)
                    }
                }
 
                Section {
                    ForEach(viewModel.books) { book in
                        BookRow(book: book, favoritesVM: favoritesVM)
                    }
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.pink.opacity(0.2).ignoresSafeArea())
            .navigationTitle("Search")
        }
    }
}
