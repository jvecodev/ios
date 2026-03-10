// Crie uma variável optional que armazene um nome. Se o nome não for nil, imprima na
// tela. Caso contrário, imprima uma mensagem dizendo que o nome não está definido.
// Tente trabalhar tanto com o if let como com o guard
// Objetivo: Trabalhar com optionals e desempacotamento seguro (if let).

var nomeOpcional: String? = "Alice"


if let nomeDesempacotado = nomeOpcional {
    print("O nome é \(nomeDesempacotado)")
} else {
    print("Nome não definido")
}


func imprimirNome (_ nome:String?){
     guard let nomeDesempacotado = nome else {
        print("Nome não definido")
        return
    }
    print("O nome é \(nomeDesempacotado)")
}

imprimirNome("Jhones")