//
//  PersonView.swift
//  Holonet
//

import SwiftUI

struct PersonView: View {
    @State private var viewModel = PersonViewModel()

    var body: some View {
        NavigationStack {
            VStack() {
                switch viewModel.state {
                case .loading:
                    ProgressView("Loading...")
                case .loaded(let details):
                    Text(details.person.name)
                        .font(.largeTitle)
                        .bold()
                    Text("Height: \(details.person.height) cm")
                    Text("Mass: \(details.person.mass) kg")
                    Text("Hair: \(details.person.hairColor)")
                    Text("Born: \(details.person.birthYear)")
                    Text("Homeworld: \(details.homeworld.name) (\(details.homeworld.climate))")
                    Text("First film: Episode \(details.firstFilm.episodeId): \(details.firstFilm.title) (\(details.firstFilm.releaseDate))")
                case .failed(let message):
                    Text(message)
                        .foregroundStyle(.red)
                }

                Text("Person #\(viewModel.currentID)")
                    .foregroundStyle(.secondary)
                
                Text("Requests: \(viewModel.requestCount)")

                Button("Next Person") {
                    Task {
                        await viewModel.loadNextPerson()
                    }
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
            .navigationTitle("Holonet")
            .task {
                await viewModel.loadPerson()
            }
        }
    }
}

#Preview {
    PersonView()
}
