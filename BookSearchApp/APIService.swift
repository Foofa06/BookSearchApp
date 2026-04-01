//
//  APIService.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

import Foundation

class APIService {
    
    func searchBooks(query: String) async throws -> [Book] {
        let encodedQuery = query.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
        let urlString = "https://openlibrary.org/search.json?q=\(encodedQuery)"
        
        guard let url = URL(string: urlString) else {
            return []
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let response = try JSONDecoder().decode(BookResponse.self, from: data)

        return response.docs.map {
            Book(
                id: $0.key,
                title: $0.title,
                authors: $0.author_name ?? [],
                publisher: $0.publisher?.first,
                coverURL: $0.cover_i != nil ? "https://covers.openlibrary.org/b/id/\($0.cover_i!)-M.jpg" : nil,
                description: nil
            )
        }
    }
}
