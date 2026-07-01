import Foundation

/// A single dictionary entry with English and Bengali translations.
struct DictionaryEntry: Identifiable, Codable, Hashable {
    let id: String
    let english: String
    let bengali: String
    let phonetic: String?
    let partOfSpeech: String?
    let exampleEnglish: String?
    let exampleBengali: String?
    let synonyms: [String]?

    enum CodingKeys: String, CodingKey {
        case id
        case english
        case bengali
        case phonetic
        case partOfSpeech = "part_of_speech"
        case exampleEnglish = "example_english"
        case exampleBengali = "example_bengali"
        case synonyms
    }
}
