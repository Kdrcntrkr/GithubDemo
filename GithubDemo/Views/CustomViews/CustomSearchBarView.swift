import SwiftUI

struct CustomSearchBarView: View {
    @Binding var text: String
    var placeholder: String = "Search user..."
    var onSearch: () -> Void

    var body: some View {
        HStack {
            TextField(placeholder, text: $text)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .onSubmit {
                    onSearch()
                }
            Button {
                onSearch()
            } label: {
                Image(systemName: "magnifyingglass")
                    .imageScale(.large)
            }
            .disabled(text.isEmpty)
        }
        .padding(.horizontal)
    }
}

#Preview {
    @Previewable @State var query = ""
    return CustomSearchBarView(text: .constant(""), onSearch: {})
}
