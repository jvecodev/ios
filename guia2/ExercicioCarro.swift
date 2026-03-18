class Carro {
    var marca: String
    var modelo: String
    var ano: Int {
        willSet {
            print("O ano do carro está mudando de \(ano) para \(newValue)")
        }
        didSet {
            if ano > oldValue {
                print("O carro ficou mais novo!")
            }
        }
    }

    init(marca: String, modelo: String, ano: Int) {
        self.marca = marca
        self.modelo = modelo
        self.ano = ano
    }
}

// Teste
let meuCarro = Carro(marca: "Toyota", modelo: "Corolla", ano: 2022)
meuCarro.ano = 2024 // Dispara o willSet