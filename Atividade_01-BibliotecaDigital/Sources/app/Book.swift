import Foundation



class Book {

    var title: String

    var author: Author

    var publicationYear: Int

    var isAvailable: Bool



    init(title: String, author: Author, publicationYear: Int, isAvailable: Bool = true) {

        self.title = title

        self.author = author

        self.publicationYear = publicationYear

        self.isAvailable = isAvailable

    }



    // Requisito: Define a propriedade disponivel como false

    func loan() {

        self.isAvailable = false

    }



    // Requisito: Define a propriedade disponivel como true

    func returnBook() {

        self.isAvailable = true

    }

}