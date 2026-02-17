//
//  NotesModel.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//

import Foundation

struct Note: Codable, Identifiable {
    var id: UUID = UUID()
    var title: String
    var content: String
    var isCompleted: Bool
    
    init(title: String, content: String = "None", isCompleted: Bool = false) {
        self.title = title
        self.content = content
        self.isCompleted = isCompleted
    }
    
    enum CodingKeys: String, CodingKey {
        case id = "note_id"
        case title = "note_title"
        case content = "note_content"
        case isCompleted
    }
    
}
