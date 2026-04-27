import Foundation

//  Teste de Atividade  01
@main
struct app {
    static func main() {
        let stephenKingAuthor = Author(
            name: "Stephen King", 
            nationality: "American", 
            birthYear: 1947
        )

        let machadoAssisAuthor = Author(
            name: "Joaquim Maria Machado de Assis", 
            nationality: "Brasileiro", 
            birthYear: 1839
        )
    
        let memoriasPostumasDeBrasCubasBook = Book(
            title: "Memórias postumas de Bras Cubas", 
            author: machadoAssisAuthor, 
            publicationYear: 1881, 
            isAvailable: true
        )

        let domCasmurroBook = Book(
            title: "Dom Casmurro", 
            author: machadoAssisAuthor, 
            publicationYear: 1899, 
            isAvailable: true
        )

        let carrieBook = Book(
            title: "Carrie", 
            author: stephenKingAuthor, 
            publicationYear: 1974, 
            isAvailable: true
        )

        let sauloMacedoUser = User(name: "Saulo Macedo", email: "saulo.macedo@gmail.com")
        let luizInacioUser = User(name: "Luiz Inácio Lula da silva", email: "9dedos@gov.br.com")

        // Execução dos métodos de empréstimo
        sauloMacedoUser.borrowBook(book: carrieBook)
        sauloMacedoUser.borrowBook(book: domCasmurroBook)
        
        // Listagem de títulos para conferência no terminal
        print("Livros com \(sauloMacedoUser.name): \(sauloMacedoUser.borrowedBooks.map { $0.title })")

        luizInacioUser.borrowBook(book: memoriasPostumasDeBrasCubasBook)
        
        // Execução do método de devolução
        sauloMacedoUser.returnBook(book: domCasmurroBook)
    }   
}