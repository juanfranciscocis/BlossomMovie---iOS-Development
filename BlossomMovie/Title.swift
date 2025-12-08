//
//  Title.swift
//  BlossomMovie
//
//  Created by Juan Cisneros on 12/8/25.
//

import Foundation


struct APIObject: Decodable {
    var results : [Title] = []
}

struct Title: Decodable, Identifiable { // Decodable to parse JSON data from API and Identifiable for SwiftUI IDs
    var id: Int?
    var title: String?
    var name: String?
    var overview: String?
    var posterPath: String?
}
