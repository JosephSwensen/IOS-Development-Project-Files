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
    // Supply a migration default for dogs saved before sortOrder was added.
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
    @State var isSheet: Bool = false
    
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
                    Button("+") {
                        isSheet = true
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                        EditButton()
                }
            }
            .sheet(isPresented: $isSheet) {
                DogDetailView()
            }
        }
    }
}

#Preview {
    DogListCell()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
