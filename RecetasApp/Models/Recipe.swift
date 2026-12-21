import Foundation


struct Recipe: Identifiable, Hashable {
    let id: String
    let name: String
    let category: String
    let area: String
    let imageURL: URL?
    let instructions: String
    let ingredients: [String]  
}
