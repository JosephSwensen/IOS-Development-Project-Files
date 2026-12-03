//
//  PersonView.swift
//  Holonet
//

import SwiftUI

struct PersonView: View {
    @State private var person: Person?
    @State private var currentID = 1

    private let service = SWAPIService()

    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                if let person {
                    Text(person.name)
                        .font(.largeTitle)
                        .bold()
                    Text("Height: \(person.height) cm")
                    Text("Mass: \(person.mass) kg")
                    Text("Hair: \(person.hairColor)")
                    Text("Born: \(person.birthYear)")
                } else {
                    ProgressView("Loading...")
                }

                Text("Person #\(currentID)")
                    .foregroundStyle(.secondary)

                Button("Next Person") {
                    // Part 3: Load the next person here
                    currentID += 1
                    person = nil
                    Task {
                        person = await service.fetchPerson(id: currentID)
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Holonet")
            // Part 2: Add .task here
            .task {
                person = await service.fetchPerson(id: currentID)
            }
        }
    }
}

#Preview {
    PersonView()
}
