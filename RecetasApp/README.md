## Resolución de preguntas
1. ¿Qué estados tiene el ViewModel y por qué la app no se congela mientras carga (async/await, .task)?-Richard Tong Bustamante

RecipesViewModel tiene un enum LoadState con 3 estados: .loading (muestra ProgressView("Cargando recetas…")), .loaded([Recipe]) (muestra el grid) y .failed(String) (muestra el mensaje de error y el botón Reintentar).
La app no se congela porque loadRecipes() es async y se llama desde .task: al hacer la petición a TheMealDB con try await URLSession.shared.data(from: url), Swift suspende esa tarea en segundo plano sin bloquear el hilo principal (@MainActor). Cuando llega la respuesta, actualiza state y, gracias a @Observable, SwiftUI redibuja la vista solo.

2. ¿Para qué sirven el DTO y Codable, y cómo se convierte la respuesta de la API en el modelo? - Angela Cecilia Barrenechea Alvarez

El DTO (MealsResponse y MealDTO) representa exactamente la estructura del JSON que devuelve TheMealDB (por ejemplo idMeal, strMeal, y los 20 campos sueltos strIngredient1...20 y strMeasure1...20). Gracias a Decodable (parte de Codable), JSONDecoder convierte ese JSON en structs de Swift automáticamente. Luego el método toRecipe() limpia los opcionales, une cada medida con su ingrediente en un arreglo [String], convierte strMealThumb a URL? y devuelve el modelo limpio Recipe que usan las vistas. Así, si la API cambia, solo se toca el DTO y no las pantallas.

3. ¿Cómo llega el elemento al detalle (NavigationLink y navigationDestination)? - Angel Miguel Ramírez Díaz

El modelo Recipe conforma Hashable. En el grid, cada tarjeta está envuelta en NavigationLink(value: recipe), que no crea la pantalla de destino por adelantado sino que envía el valor de la receta tocada al NavigationStack. Luego .navigationDestination(for: Recipe.self) recibe esa recipe y abre RecipeDetailView(recipe: recipe).


4. ¿Qué hacen @DocumentID y addDocument(from:)? - Silva Torres Juan David
@DocumentID var id: String?: al leer de Firestore, rellena automáticamente la propiedad id con el ID real del documento; y al guardar, evita escribir ese id como un campo duplicado dentro del documento.

  
addDocument(from:): toma el struct FavoriteRecipe (que conforma Codable) y lo guarda directamente en la colección "favorites" con un ID autogenerado, sin tener que armar diccionarios manuales ([String: Any]).




## Integrantes

|Código|Apellidos y nombres|

|i202506266|Richard German Tong Bustamante|
|i202507383|Angela Cecilia Barrenechea Alvarez|
|i202507939|Angel Miguel Ramirez Diaz|
|i202507453|Juan David Silva Torres|



