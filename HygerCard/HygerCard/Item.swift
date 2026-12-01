//
//  Item.swift
//  HygerCard
//
//  Created by Christopher Boette on 11/21/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}


//@Model
final class Blyg: Hashable, Identifiable {
    static func == (lhs: Blyg, rhs: Blyg) -> Bool {
        lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }

    let id: UUID
    var title: String
    var authors: [String]
    var location: URL

    init(title: String, authors: [String], location: URL) {
        self.id = UUID()
        self.title = title
        self.authors = authors
        self.location = location
    }
}

enum Kind: String { case fragment, thread}

//@Model
final class Post: Identifiable {
    let id: UUID
    let kind: Kind
    let parent: Blyg
    let author: [String]
    let body: String
    let hasQuote: Bool
    
    init(parent: Blyg, kind: Kind, author: [String], body: String, hasQuote: Bool) {
        self.id = UUID()
        self.parent = parent
        self.kind = kind
        self.author = author
        self.body = body
        self.hasQuote = hasQuote
    }
}
