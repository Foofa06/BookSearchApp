//
//  Book.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//

struct Book: Identifiable, Codable {
    let id: String
    let title: String
    let authors: [String]
    let publisher: String?
    let coverURL: String?
    let description: String?
}
