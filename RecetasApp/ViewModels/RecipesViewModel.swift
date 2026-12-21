import Foundation
import Observation


enum LoadState {
    case loading
    case loaded([Recipe])
    case failed(String)
}

@MainActor
@Observable
final class RecipesViewModel {
    var state: LoadState = .loading
    var query = "chicken"

    private let service = RecipeAPIService()
    nonisolated init() {}

    func loadRecipes() async {
        state = .loading
        let text = query.trimmingCharacters(in: .whitespaces)
        do {
            let items = try await service.searchRecipes(query: text.isEmpty ? "chicken" : text)
            state = .loaded(items)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
