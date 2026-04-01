//
//  BookResponse.swift
//  BookSearchApp
//
//  Created by Fawzia Jassim on 3/29/26.
//


import Foundation

struct BookResponse: Codable {
    let docs: [BookDoc]
}

struct BookDoc: Codable {
    let key: String
    let title: String
    let author_name: [String]?
    let publisher: [String]?
    let cover_i: Int?   
}
