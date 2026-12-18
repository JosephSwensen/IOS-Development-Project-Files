import SwiftData
import Foundation
import SwiftUI

struct DogDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss

    private let service: any DogAPIServiceProtocol
    @State private var dogImage: URL?
    @State private var dogAssetName: String?
    @State private var dogName = ""

    init(service: any DogAPIServiceProtocol = DogAPIService()) {
        self.service = service
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Meet your new dog")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.green)

                dogImageView

                VStack(alignment: .leading, spacing: 8) {
                    Text("Name")
                        .font(.headline)

                    TextField("Enter a name", text: $dogName)
                        .textFieldStyle(.roundedBorder)
                }

                Button {
                    guard let dogImage else { return }
                    modelContext.insert(SavedDog(name: dogName, image: dogImage))
                    dismiss()
                } label: {
                    Label("Save Dog", systemImage: "checkmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .disabled(dogImage == nil || dogName.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
        }
        .navigationTitle("New Dog")
        .navigationBarTitleDisplayMode(.inline)
        .task {
            dogAssetName = try? await service.getRandomDogAssetName()
            if dogAssetName == nil {
                dogImage = try? await service.getRandomDog()
            }
        }
    }

    @ViewBuilder
    private var dogImageView: some View {
        if let dogAssetName {
            Image(dogAssetName)
                .resizable()
                .scaledToFill()
                .frame(maxWidth: .infinity, minHeight: 260, maxHeight: 340)
                .background(Color.green.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 16))
        } else if let dogImage {
            AsyncImage(url: dogImage) { image in
                image
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                ProgressView()
                    .frame(maxWidth: .infinity, minHeight: 260)
            }
            .frame(maxWidth: .infinity, minHeight: 260, maxHeight: 340)
            .background(Color.green.opacity(0.12))
            .clipShape(RoundedRectangle(cornerRadius: 16))
        } else {
            ProgressView()
                .frame(maxWidth: .infinity, minHeight: 260)
        }
    }
}

#Preview {
    NavigationStack {
        DogDetailView(service: FakeDogAPIService())
    }
    .modelContainer(for: SavedDog.self, inMemory: true)
}
