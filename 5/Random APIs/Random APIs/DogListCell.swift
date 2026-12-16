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
    
    init(id: UUID = UUID(), name: String, image: URL) {
        self.id = id
        self.name = name
        self.image = image
    }
}


struct DogListCell: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var savedDogs: [SavedDog] = []
    @State var isSheet: Bool = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(savedDogs, id: \.self) { dog in
                    Text(dog.name)
                }
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("+") {
                        isSheet = true
                    }
                }
            }
        }
        .sheet(isPresented: $isSheet) {
            DogDetailView()
        }
    }
}

#Preview {
    DogListCell()
        .modelContainer(for: SavedDog.self, inMemory: true)
}
