import SwiftUI

struct DictionaryRowView: View {
    let entry: DictionaryEntry

    var body: some View {
        HStack(alignment: .top, spacing: AppSpacing.md) {
            VStack(alignment: .leading, spacing: AppSpacing.xs) {
                Text(entry.english)
                    .font(AppTypography.headline)
                    .foregroundStyle(AppColors.textPrimary)

                if let partOfSpeech = entry.partOfSpeech {
                    Text(partOfSpeech)
                        .font(AppTypography.caption)
                        .foregroundStyle(AppColors.textSecondary)
                }
            }

            Spacer()

            Text(entry.bengali)
                .font(AppTypography.body)
                .foregroundStyle(AppColors.accent)
                .multilineTextAlignment(.trailing)
        }
        .padding(.vertical, AppSpacing.xs)
    }
}

#Preview {
    List {
        DictionaryRowView(entry: DictionaryEntry(
            id: "1",
            english: "Hello",
            bengali: "হ্যালো",
            phonetic: "həˈloʊ",
            partOfSpeech: "interjection",
            exampleEnglish: "Hello, how are you?",
            exampleBengali: "হ্যালো, আপনি কেমন আছেন?",
            synonyms: ["Hi", "Hey"]
        ))
    }
}
