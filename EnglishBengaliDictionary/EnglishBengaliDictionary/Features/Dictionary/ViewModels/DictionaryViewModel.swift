import Foundation

@MainActor
final class DictionaryViewModel: BaseViewModel {
    @Published private(set) var entries: [DictionaryEntry] = []
    @Published var searchText = ""

    private let service: DictionaryServiceProtocol

    init(service: DictionaryServiceProtocol = DictionaryService()) {
        self.service = service
    }

    var filteredEntries: [DictionaryEntry] {
        service.search(searchText, in: entries)
    }

    var groupedEntries: [(letter: String, entries: [DictionaryEntry])] {
        let grouped = Dictionary(grouping: filteredEntries) { entry in
            String(entry.english.prefix(1).uppercased())
        }
        return grouped
            .map { (letter: $0.key, entries: $0.value.sorted { $0.english < $1.english }) }
            .sorted { $0.letter < $1.letter }
    }

    func loadEntries() async {
        setLoading(true)
        do {
            entries = try await service.fetchEntries()
            setLoading(false)
        } catch {
            setError(error.localizedDescription)
        }
    }
}
