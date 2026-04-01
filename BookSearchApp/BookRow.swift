//
//  BookRow.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import SwiftUI

struct BookRow: View {

    let book: Book
    @ObservedObject var favoritesVM: FavoritesViewModel

    var body: some View {

        HStack(spacing: 12) {
            
            // Book Cover
            AsyncImage(url: URL(string: book.coverURL ?? "")) { image in
                image.resizable()
            } placeholder: {
                ProgressView()
            }
            .frame(width: 50, height: 70)
            .cornerRadius(6)

            VStack(alignment: .leading, spacing: 4) {

                Text(book.title)
                    .font(.headline)

                Text(book.authors.joined(separator: ", "))
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }

            Spacer()

            Button {
                withAnimation {
                    favoritesVM.toggleFavorite(book: book)
                }
            } label: {
                Image(systemName: favoritesVM.isFavorite(book: book) ? "star.fill" : "star")
                    .foregroundColor(.purple)
                    .font(.title2)
                    .scaleEffect(favoritesVM.isFavorite(book: book) ? 1.2 : 1.0)
            }
        }
        .padding(.vertical, 6)
    }
}
