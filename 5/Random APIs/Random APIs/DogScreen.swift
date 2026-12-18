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
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                Text("Your saved companion")
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(.green)

                AsyncImage(url: dogPic) { image in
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

                VStack(alignment: .leading, spacing: 8) {
                    Text("Name")
                        .font(.headline)

                    TextField("Enter a name", text: $name)
                        .textFieldStyle(.roundedBorder)
                }

                Button {
                    savedDog.name = name
                    dismiss()
                } label: {
                    Label("Save Changes", systemImage: "checkmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .tint(.green)
                .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            }
            .padding()
        }
        .navigationTitle("Dog Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
