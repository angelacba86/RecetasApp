import Foundation
import FirebaseFirestore


struct FavoritesService {
    private var collection: CollectionReference {
        Firestore.firestore().collection("favorites")
    }


    func add(_ item: FavoriteRecipe) throws {
        _ = try collection.addDocument(from: item)
    }

  
    func listen(onChange: @escaping ([FavoriteRecipe]) -> Void,
                onError: @escaping (Error) -> Void) -> ListenerRegistration {
        collection
            .order(by: "addedAt", descending: true)
            .addSnapshotListener { snapshot, error in
                if let error {
                    onError(error)
                    return
                }
                let items = snapshot?.documents.compactMap { document in
                    try? document.data(as: FavoriteRecipe.self)
                } ?? []
                onChange(items)
            }
    }
}
