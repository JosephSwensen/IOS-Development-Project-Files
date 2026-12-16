//
//  DogDetailView.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/15/26.
//

import SwiftData
import Foundation
import SwiftUI

struct DogDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State var dogImage: URL?
    @State var dogName: String = ""
    
    var body: some View {
        VStack {
            Group {
                if let url = dogImage {
                    AsyncImage(url: url) { image in
                        image
                            .resizable()
                            .scaledToFill()
                            .frame(width: 400, height: 400)
                            .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    } placeholder: {
                        ProgressView()
                    }
                    
                }
                TextField("Enter name for dog", text: $dogName)
                    .padding()
                    .textFieldStyle(.roundedBorder)
                    .frame(width:300)
                
                Button("Save") {
                    guard let dogImage else { return }
                    let dog = SavedDog(name: dogName, image: dogImage)
                    modelContext.insert(dog)
                    dismiss()
                }
                .disabled(dogImage == nil)
                .padding()
            }
            .task {
                let DogAPIService = DogAPIService()
                
                dogImage = try? await DogAPIService.getRandomDog()
            }
        }
    }
}

#Preview {
    DogDetailView()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
