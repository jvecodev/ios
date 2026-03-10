// sistema de cadastro de livros, da maneira mais simples possível, utilizando apenas arrays e funções


struct Livro {
    var titulo: String
    var autor: String
    var ano: Int
    var disponivel: Bool = true
}

var livros: [Livro] = []

func cadastrarLivro(_ titulo: String, _ autor: String, _ ano: Int) {
    livros.append(Livro(titulo: titulo, autor: autor, ano: ano))
}

func listarLivros() {
    for livro in livros {
        print("Título: \(livro.titulo), Autor: \(livro.autor), Ano: \(livro.ano), Disponível: \(livro.disponivel)")
    }
}

// o livro escolhido deve ser marcado como indisponível, para que não possa ser escolhido novamente

func escolherLivro() -> Livro? {
    print("Digite o título do livro que deseja escolher:")
    let titulo = readLine() ?? ""

    for i in 0..<livros.count {
        if livros[i].titulo.lowercased() == titulo.lowercased() {
            if livros[i].disponivel {
                livros[i].disponivel = false
                return livros[i]
            } else {
                print("Livro indisponível. Escolha outro livro.")
                return nil
            }
        }
    }

    print("Livro não encontrado. Tente novamente.")
    return nil 
}

// escolher livros ou cadastrar novos livros, ou listar os livros cadastrados
// se escolher 4, encerrar programa e terminal

var rodando = true

while rodando {
    
    print("Digite '1' para cadastrar um novo livro, '2' para listar os livros cadastrados, '3' para escolher um livro ou '4' para sair:")
    let escolha = readLine() ?? ""

    switch escolha {
    case "1":
        print("Digite o título do livro:")
        let titulo = readLine() ?? ""
        print("Digite o autor do livro:")
        let autor = readLine() ?? ""
        print("Digite o ano de publicação do livro:")
        let ano = Int(readLine() ?? "") ?? 0
        cadastrarLivro(titulo, autor, ano)

    case "2":
        listarLivros()
    case "3":
        if let livroEscolhido = escolherLivro() {
            print("Você escolheu: \(livroEscolhido.titulo) de \(livroEscolhido.autor)")
        }
    case "4":
        rodando = false
    default:
        print("Opção inválida. Tente novamente.")
    
    }

}




