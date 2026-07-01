import Foundation

/// Generic data loading protocol. Implement per data source.
protocol DataService {
    associatedtype Model: Decodable
    func load() async throws -> [Model]
}

/// Loads JSON arrays from the app bundle.
struct JSONDataService<T: Decodable>: DataService {
    typealias Model = T

    let filename: String
    let bundle: Bundle

    init(filename: String, bundle: Bundle = .main) {
        self.filename = filename
        self.bundle = bundle
    }

    func load() async throws -> [T] {
        guard let url = bundle.url(forResource: filename, withExtension: "json") else {
            throw DataServiceError.fileNotFound(filename)
        }

        let data = try Data(contentsOf: url)
        let decoder = JSONDecoder()
        return try decoder.decode([T].self, from: data)
    }
}

enum DataServiceError: LocalizedError {
    case fileNotFound(String)

    var errorDescription: String? {
        switch self {
        case .fileNotFound(let name):
            return "Could not find data file: \(name).json"
        }
    }
}
