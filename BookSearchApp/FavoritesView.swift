//
//  FavoritesView.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import SwiftUI
 
struct FavoritesView: View {
 
    @ObservedObject var viewModel: FavoritesViewModel
 
    var body: some View {
        NavigationStack {
            List {
                ForEach(viewModel.favorites) { book in
                    HStack(spacing: 12) {
                        AsyncImage(url: URL(string: book.coverURL ?? "")) { image in
                            image.resizable()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(width: 50, height: 70)
                        .cornerRadius(6)
 
                        VStack(alignment: .leading) {
                            Text(book.title ?? "Unknown Title")
                                .font(.headline)
 
                            Text(book.authors ?? "")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                }
                .onDelete(perform: deleteBook)
            }
            .scrollContentBackground(.hidden)
            .background(Color.pink.opacity(0.2).ignoresSafeArea())
            .navigationTitle("Favorites")
        }
    }
 
    func deleteBook(at offsets: IndexSet) {
        for index in offsets {
            let book = viewModel.favorites[index]
            viewModel.removeFavorite(book: book)
        }
    }
}
