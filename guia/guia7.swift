// Criando uma variável optional
var nomeOpcional: String? = "Alice"
// Usando if let para desempacotar e acessar o valor
if let nomeDesempacotado = nomeOpcional {
    print("O nome é \(nomeDesempacotado)")
} else {
    print("Nome não definido")
}
// Usando guard let para desempacotar e acessar o valor
guard let nomeDesempacotado = nomeOpcional else {
    print("Nome não definido")
    return
}
print("O nome é \(nomeDesempacotado)")