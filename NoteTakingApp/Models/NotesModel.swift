//
//  NotesModel.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//

import Foundation


struct Note: Identifiable {
    let id = UUID()
    var title: String
    var content: String
    var isCompleted: Bool
    
    init(title: String, content: String = "", isCompleted: Bool = false) {
        self.title = title
        self.content = content
        self.isCompleted = isCompleted
    }
    
}
