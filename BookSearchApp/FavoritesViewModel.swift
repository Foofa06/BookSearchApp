//
//  FavoritesViewModel.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import Foundation
import SwiftUI
import CoreData
import Combine 

class FavoritesViewModel: ObservableObject {
    
    @Published var favorites: [BookEntity] = []
    let context = CoreDataManager.shared.context

    init() {
        fetchFavorites()
    }

    func fetchFavorites() {
        let request = NSFetchRequest<BookEntity>(entityName: "BookEntity")
        
        do {
            favorites = try context.fetch(request)
        } catch {
            print("Fetch error:", error)
        }
    }

    func isFavorite(book: Book) -> Bool {
        favorites.contains { $0.id == book.id }
    }

    func toggleFavorite(book: Book) {
        
        let request = NSFetchRequest<BookEntity>(entityName: "BookEntity")
        request.predicate = NSPredicate(format: "id == %@", book.id)

        if let existing = try? context.fetch(request), let first = existing.first {
            // REMOVE
            context.delete(first)
        } else {
            // ADD
            let entity = BookEntity(context: context)
            entity.id = book.id
            entity.title = book.title
            entity.authors = book.authors.joined(separator: ", ")
            entity.publisher = book.publisher
            entity.coverURL = book.coverURL
            entity.desc = book.description
        }

        CoreDataManager.shared.save()
        fetchFavorites()
    }

    func removeFavorite(book: BookEntity) {
        context.delete(book)
        CoreDataManager.shared.save()
        fetchFavorites()
    }
}
