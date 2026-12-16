//
//  DogScreen.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/16/26.
//

import SwiftUI
import SwiftData
import Foundation

struct DogScreen: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State var name: String
    @State var dogPic: URL
    @State var newName: String = ""
    @State var savedDog: SavedDog
    
    var body: some View {
        VStack {
            AsyncImage(url: dogPic) { image in
                image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 400, height: 400)
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
            } placeholder: {
                ProgressView()
            }
            
            TextField("Enter name for dog", text: $name)
                .padding()
                .textFieldStyle(.roundedBorder)
                .frame(width:300)
            
            Button("Save") {
                newName = name
                let newDog = SavedDog(name: newName, image: dogPic)
                let deletedDog = savedDog
                modelContext.delete(deletedDog)
                modelContext.insert(newDog)
                dismiss()
                
            }
        }
    }
}
