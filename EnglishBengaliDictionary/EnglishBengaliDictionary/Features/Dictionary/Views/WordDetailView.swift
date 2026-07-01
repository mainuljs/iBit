import SwiftUI

struct WordDetailView: View {
    let entry: DictionaryEntry

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppSpacing.lg) {
                headerSection
                translationSection

                if entry.exampleEnglish != nil || entry.exampleBengali != nil {
                    exampleSection
                }

                if let synonyms = entry.synonyms, synonyms.isNotEmpty {
                    synonymsSection(synonyms)
                }
            }
            .padding(AppSpacing.md)
        }
        .navigationTitle(entry.english)
        .navigationBarTitleDisplayMode(.large)
    }

    private var headerSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.sm) {
            Text(entry.english)
                .font(AppTypography.largeTitle)

            HStack(spacing: AppSpacing.sm) {
                if let phonetic = entry.phonetic {
                    Label(phonetic, systemImage: "speaker.wave.2")
                        .font(AppTypography.callout)
                        .foregroundStyle(AppColors.textSecondary)
                }

                if let partOfSpeech = entry.partOfSpeech {
                    Text(partOfSpeech)
                        .font(AppTypography.caption)
                        .padding(.horizontal, AppSpacing.sm)
                        .padding(.vertical, AppSpacing.xs)
                        .background(Color(.tertiarySystemFill))
                        .clipShape(Capsule())
                }
            }
        }
    }

    private var translationSection: some View {
        CardView {
            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Text("Bengali")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textSecondary)
                    .textCase(.uppercase)

                Text(entry.bengali)
                    .font(.title)
                    .foregroundStyle(AppColors.accent)
            }
        }
    }

    private var exampleSection: some View {
        CardView {
            VStack(alignment: .leading, spacing: AppSpacing.md) {
                Text("Example")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textSecondary)
                    .textCase(.uppercase)

                if let exampleEnglish = entry.exampleEnglish {
                    VStack(alignment: .leading, spacing: AppSpacing.xs) {
                        Text("English")
                            .font(AppTypography.footnote)
                            .foregroundStyle(AppColors.textSecondary)
                        Text(exampleEnglish)
                            .font(AppTypography.body)
                    }
                }

                if let exampleBengali = entry.exampleBengali {
                    VStack(alignment: .leading, spacing: AppSpacing.xs) {
                        Text("Bengali")
                            .font(AppTypography.footnote)
                            .foregroundStyle(AppColors.textSecondary)
                        Text(exampleBengali)
                            .font(AppTypography.body)
                    }
                }
            }
        }
    }

    private func synonymsSection(_ synonyms: [String]) -> some View {
        CardView {
            VStack(alignment: .leading, spacing: AppSpacing.sm) {
                Text("Synonyms")
                    .font(AppTypography.caption)
                    .foregroundStyle(AppColors.textSecondary)
                    .textCase(.uppercase)

                FlowLayout(spacing: AppSpacing.sm) {
                    ForEach(synonyms, id: \.self) { synonym in
                        Text(synonym)
                            .font(AppTypography.callout)
                            .padding(.horizontal, AppSpacing.sm)
                            .padding(.vertical, AppSpacing.xs)
                            .background(Color(.tertiarySystemFill))
                            .clipShape(Capsule())
                    }
                }
            }
        }
    }
}

/// Simple horizontal flow layout for tags.
struct FlowLayout: Layout {
    var spacing: CGFloat = 8

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let result = arrange(proposal: proposal, subviews: subviews)
        return result.size
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        let result = arrange(proposal: proposal, subviews: subviews)
        for (index, position) in result.positions.enumerated() {
            subviews[index].place(
                at: CGPoint(x: bounds.minX + position.x, y: bounds.minY + position.y),
                proposal: .unspecified
            )
        }
    }

    private func arrange(proposal: ProposedViewSize, subviews: Subviews) -> (size: CGSize, positions: [CGPoint]) {
        let maxWidth = proposal.width ?? .infinity
        var positions: [CGPoint] = []
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for subview in subviews {
            let size = subview.sizeThatFits(.unspecified)
            if x + size.width > maxWidth, x > 0 {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            positions.append(CGPoint(x: x, y: y))
            rowHeight = max(rowHeight, size.height)
            x += size.width + spacing
        }

        return (CGSize(width: maxWidth, height: y + rowHeight), positions)
    }
}

#Preview {
    NavigationStack {
        WordDetailView(entry: DictionaryEntry(
            id: "1",
            english: "Water",
            bengali: "পানি",
            phonetic: "ˈwɔːtər",
            partOfSpeech: "noun",
            exampleEnglish: "I need a glass of water.",
            exampleBengali: "আমার এক গ্লাস পানি দরকার।",
            synonyms: ["H2O", "Aqua"]
        ))
    }
}
