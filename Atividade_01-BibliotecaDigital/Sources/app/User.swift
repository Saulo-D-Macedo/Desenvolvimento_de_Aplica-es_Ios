import Foundation



class User {

    var name: String

    var email: String

    var borrowedBooks: [Book]



    init(name: String, email: String, borrowedBooks: [Book] = []) {

        self.name = name

        self.email = email

        self.borrowedBooks = borrowedBooks

    }



    // Método: pegarEmprestado

    func borrowBook(book: Book) {

        if book.isAvailable {

            borrowedBooks.append(book)

            book.loan() // Chamada obrigatória ao método do livro

            print("O livro '\(book.title)' foi emprestado para \(name).")

        } else {

            print("O livro '\(book.title)' já está emprestado no momento.")

        }

    }



    // Método: devolverLivro

    func returnBook(book: Book) {

        // Remove o livro da lista do usuário

        if let index = borrowedBooks.firstIndex(where: { $0 === book }) {

            borrowedBooks.remove(at: index)

            book.returnBook() // Chamada obrigatória ao método do livro

            print("\(name) devolveu o livro '\(book.title)' com sucesso.")

        }

    }

}