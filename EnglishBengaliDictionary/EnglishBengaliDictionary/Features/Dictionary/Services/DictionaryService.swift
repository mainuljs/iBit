import Foundation

/// Loads and filters dictionary entries.
protocol DictionaryServiceProtocol {
    func fetchEntries() async throws -> [DictionaryEntry]
    func search(_ query: String, in entries: [DictionaryEntry]) -> [DictionaryEntry]
}

struct DictionaryService: DictionaryServiceProtocol {
    private let dataService = JSONDataService<DictionaryEntry>(filename: "sample_dictionary")

    func fetchEntries() async throws -> [DictionaryEntry] {
        try await dataService.load()
    }

    func search(_ query: String, in entries: [DictionaryEntry]) -> [DictionaryEntry] {
        let trimmed = query.trimmed.lowercased()
        guard trimmed.isNotEmpty else { return entries }

        return entries.filter { entry in
            entry.english.lowercased().contains(trimmed)
                || entry.bengali.contains(query.trimmed)
                || (entry.synonyms?.contains { $0.lowercased().contains(trimmed) } ?? false)
        }
    }
}
