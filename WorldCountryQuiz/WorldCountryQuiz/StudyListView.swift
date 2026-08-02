import SwiftUI

struct StudyListView: View {
    @State private var searchText: String = ""

    private var filtered: [Country] {
        guard !searchText.isEmpty else { return CountryData.all }
        return CountryData.all.filter {
            $0.nameJa.localizedCaseInsensitiveContains(searchText)
                || $0.nameEn.localizedCaseInsensitiveContains(searchText)
                || $0.capitalJa.localizedCaseInsensitiveContains(searchText)
        }
    }

    private var grouped: [(Continent, [Country])] {
        Continent.allCases.compactMap { continent in
            let countries = filtered.filter { $0.continent == continent }
            return countries.isEmpty ? nil : (continent, countries)
        }
    }

    var body: some View {
        NavigationStack {
            List {
                ForEach(grouped, id: \.0) { continent, countries in
                    Section(continent.rawValue) {
                        ForEach(countries) { country in
                            NavigationLink(value: country) {
                                HStack {
                                    Text(country.flag)
                                        .font(.title2)
                                    VStack(alignment: .leading) {
                                        Text(country.nameJa)
                                            .font(.body)
                                        Text(country.capitalJa)
                                            .font(.caption)
                                            .foregroundStyle(.secondary)
                                    }
                                }
                            }
                        }
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                BannerAdView()
            }
            .navigationTitle("世界の国名")
            .searchable(text: $searchText, prompt: "国名や首都で検索")
            .navigationDestination(for: Country.self) { country in
                StudyDetailView(country: country)
            }
        }
    }
}

#Preview {
    StudyListView()
}
