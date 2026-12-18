import Foundation

protocol DogAPIServiceProtocol {
    func getRandomDog() async throws -> URL?
    func getRandomDogAssetName() async throws -> String?
}

extension DogAPIServiceProtocol {
    func getRandomDogAssetName() async throws -> String? {
        nil
    }
}

struct Dog: Codable {
    var message: String
    var status: String
}

class DogAPIService: DogAPIServiceProtocol {
    func getRandomDog() async throws -> URL? {
        guard let url = URL(string: "https://dog.ceo/api/breeds/image/random") else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let http = response as? HTTPURLResponse,
              http.statusCode == 200 else {
            throw URLError(.badServerResponse)
        }

        let decoded = try JSONDecoder().decode(Dog.self, from: data)
        return URL(string: decoded.message)
    }
}

class FakeDogAPIService: DogAPIServiceProtocol {
    private let assetNames = ["Image1", "Image2", "Image3"]
    private var nextIndex = 0

    func getRandomDog() async throws -> URL? {
        nil
    }

    func getRandomDogAssetName() async throws -> String? {
        let assetName = assetNames[nextIndex % assetNames.count]
        nextIndex += 1
        return assetName
    }
}
