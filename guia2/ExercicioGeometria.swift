protocol FormaGeometrica {
    func calcularArea() -> Double
}

struct Retangulo: FormaGeometrica {
    var largura: Double
    var altura: Double

    func calcularArea() -> Double {
        return largura * altura
    }
}

// Teste
let ret = Retangulo(largura: 10, altura: 5)
print("Área do retângulo: \(ret.calcularArea())")