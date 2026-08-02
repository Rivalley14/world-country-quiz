import SwiftUI

struct StudyDetailView: View {
    let country: Country

    var body: some View {
        VStack(spacing: 24) {
            Text(country.flag)
                .font(.system(size: 120))
            Text(country.nameJa)
                .font(.largeTitle.bold())
            Text(country.nameEn)
                .font(.title3)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 16) {
                infoRow(title: "首都", value: country.capitalJa)
                infoRow(title: "大陸", value: country.continent.rawValue)
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal)

            Spacer()
        }
        .padding(.top, 40)
        .navigationTitle(country.nameJa)
        .navigationBarTitleDisplayMode(.inline)
    }

    private func infoRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .fontWeight(.semibold)
        }
    }
}

#Preview {
    NavigationStack {
        StudyDetailView(country: CountryData.all[0])
    }
}
