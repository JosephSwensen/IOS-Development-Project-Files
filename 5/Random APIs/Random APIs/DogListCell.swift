//
//  DogListCell.swift
//  Random APIs
//
//  Created by Joseph Swensen on 12/15/26.
//

import SwiftData
import SwiftUI

@Model
class SavedDog: Identifiable, Hashable {
    var id = UUID()
    var name: String
    var image: URL
    var sortOrder: Int = 0
    
    init(id: UUID = UUID(), name: String, image: URL, sortOrder: Int = 0) {
        self.id = id
        self.name = name
        self.image = image
        self.sortOrder = sortOrder
    }
}

struct DogListCell: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SavedDog.sortOrder) private var savedDogs: [SavedDog]
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(savedDogs, id: \.self) { dog in
                    NavigationLink {
                        DogScreen(name: dog.name, dogPic: dog.image, savedDog: dog)
                    } label: {
                        Label(dog.name, systemImage: "dog")
                    }
                }
                .onDelete { indexSet in
                    for index in indexSet {
                        modelContext.delete(savedDogs[index])
                    }
                }
                .onMove { source, destination in
                    var updatedDogs = savedDogs
                    updatedDogs.move(fromOffsets: source, toOffset: destination)
                    
                    for (newIndex, dog) in updatedDogs.enumerated() {
                        dog.sortOrder = newIndex
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    NavigationLink("Add dog") {
                        DogDetailView()
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                        EditButton()
                }
            }
        }
    }
}

#Preview {
    DogListCell()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
