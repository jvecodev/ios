class Pessoa {
    var nome: String
    var idade: Int

    init(nome: String, idade: Int) {
        self.nome = nome
        self.idade = idade
        print("\(nome) foi instanciado(a).")
    }

    func exibirInformacoes() {
        print("Nome: \(nome), Idade: \(idade) anos.")
    }

    deinit {
        print("\(nome) está sendo removido da memória.")
    }
}

var pessoaExemplo: Pessoa? = Pessoa(nome: "Ana", idade: 25)
pessoaExemplo?.exibirInformacoes()
pessoaExemplo = nil 