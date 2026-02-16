//
//  NoteTakingAppApp.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//

import SwiftUI

@main
struct NoteTakingAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(NotesViewModel())
        }
    }
}
