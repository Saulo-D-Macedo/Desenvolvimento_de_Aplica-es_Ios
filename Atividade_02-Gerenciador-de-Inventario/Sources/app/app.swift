import Foundation

//  Teste de Atividade  02
// MODELO DE DADOS (STRUCT)
struct Produto {
    var nome: String
    var quantidade: Int
    var preco: Double
}

//  Teste de Atividade  02
// GERENCIADOR DE INVENTÁRIO (CLASSE)
class GerenciadorDeInventario {
    var listaProdutos: [Produto] = []

    // RN: Adiciona um novo produto à lista
    func adicionarProduto(produto: Produto) {
        listaProdutos.append(produto)
    }

    // RN: Calcula e retorna o valor total do inventário
    func calcularValorTotal() -> Double {
        return listaProdutos.reduce(0) { $0 + ($1.preco * Double($1.quantidade)) }
    }

    // RN: Retorna lista com quantidade abaixo do especificado
    func listarProdutosAbaixoDe(quantidade: Int) -> [Produto] {
        return listaProdutos.filter { $0.quantidade < quantidade }
    }
    
    // RN: Exibe nome, estoque e preço
    func exibirInformacoesProduto(produto: Produto) {
        print("Produto: \(produto.nome) | Estoque: \(produto.quantidade) | Preço: R$\(produto.preco)")
    }
}

//  Teste de Atividade  02
@main
struct app {
    static func main() {
        let gerenciador = GerenciadorDeInventario()
        
        // 1. Instanciando produtos (Mínimo de 3 conforme o roteiro)
        let produto1 = Produto(nome: "iPhone 15", quantidade: 12, preco: 4999.0)
        let produto2 = Produto(nome: "MacBook Air", quantidade: 2, preco: 7500.0)
        let produto3 = Produto(nome: "AirPods Pro", quantidade: 15, preco: 1899.0)
        
        // 2. Adicionando ao inventário
        gerenciador.adicionarProduto(produto: produto1)
        gerenciador.adicionarProduto(produto: produto2)
        gerenciador.adicionarProduto(produto: produto3)
        
        // 3. Execução das Regras de Negócio
        print("Valor Total do Inventário: R$\(gerenciador.calcularValorTotal())")
        
        print("\nProdutos com estoque baixo (menos de 5 unidades):")
        let baixos = gerenciador.listarProdutosAbaixoDe(quantidade: 5)
        
        // 4. Exibição formatada
        baixos.forEach { gerenciador.exibirInformacoesProduto(produto: $0) }
    }
}