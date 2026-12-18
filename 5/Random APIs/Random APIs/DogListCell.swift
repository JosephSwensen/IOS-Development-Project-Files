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
        List {
            Section {
                if savedDogs.isEmpty {
                    Text("Add a dog to get started.")
                        .foregroundStyle(.secondary)
                } else {
                    ForEach(savedDogs) { dog in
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
            } header: {
                Text("Saved Dogs")
            }
        }
        .listStyle(.insetGrouped)
        .navigationTitle("Dogs")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                EditButton()
            }
            ToolbarItem(placement: .topBarTrailing) {
                NavigationLink {
                    DogDetailView()
                } label: {
                    Image(systemName: "plus")
                }
            }
        }
    }
}

#Preview {
    DogListCell()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
