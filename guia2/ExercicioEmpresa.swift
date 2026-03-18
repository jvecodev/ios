class Funcionario {
    var salarioBase: Double

    init(salarioBase: Double) {
        self.salarioBase = salarioBase
    }

    func calcularSalario() -> Double {
        return salarioBase
    }
}

final class Gerente: Funcionario {
    override func calcularSalario() -> Double {
        // Gerente ganha base + bônus de 20%
        return super.calcularSalario() * 1.2
    }
}

// Se tentássemos criar "class Diretor: Gerente", o Swift daria erro por causa do 'final'.