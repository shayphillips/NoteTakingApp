//
//  AddEditNoteView.swift
//  NoteTakingApp
//
//  Created by Shay Phillips on 2/15/26.
//
//  Add / edit note

import SwiftUI

struct AddEditNoteView: View {
    var body: some View {
        VStack {

            HStack{
                // Add New Note Button
                
                Spacer()
                Button{
                    
                } label: {
                    Image(systemName: "square.and.pencil")
                        .resizable()
                        .frame(width: 30, height: 30)
                }
            }
            
            HStack{
                // Title
                Text("Note Details")
                    .font(.largeTitle)
                    .bold()
                
                Spacer()
            }
            
            
            
            
            
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    AddEditNoteView()
}
