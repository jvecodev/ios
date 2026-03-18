import Foundation

// 4. Extensão de String
extension String {
    func formatarParaNumeroSerie() -> String {
        let pad = "00000"
        return pad.prefix(max(0, 5 - self.count)) + self
    }
}

// 3. Protocolo
protocol Atualizavel {
    func atualizarSoftware()
}

// 1. Classe Base
class DispositivoEletronico {
    let marca: String
    var modelo: String
    var preco: Double {
        willSet { print("Aviso: Preço de \(modelo) mudará de \(preco) para \(newValue)") }
        didSet { print("Confirmado: Preço alterado de \(oldValue) para \(preco)") }
    }
    private(set) var numeroSerie: String
    var ligado: Bool = false

    var precoComDesconto: Double {
        return preco * 0.9
    }

    init(marca: String, modelo: String, preco: Double) {
        self.marca = marca
        self.modelo = modelo
        self.preco = preco
        // Gera um serial "aleatório" para exemplo
        self.numeroSerie = UUID().uuidString.prefix(8).uppercased()
    }

    convenience init(marca: String, modelo: String) {
        self.init(marca: marca, modelo: modelo, preco: 99.99)
    }

    func ligar() {
        if !ligado { ligado = true; print("\(modelo) ligado.") }
    }

    func desligar() {
        if ligado { ligado = false; print("\(modelo) desligado.") }
    }

    func exibirDetalhes() {
        print("--- Detalhes ---")
        print("Marca: \(marca) | Modelo: \(modelo)\nSerial: \(numeroSerie)\nPreço: R$\(preco) (Com desconto: R$\(precoComDesconto))\nStatus: \(ligado ? "Ligado" : "Desligado")")
    }
    
    deinit { print("Removendo \(modelo) do inventário.") }
}

// 2. Subclasses
final class Smartphone: DispositivoEletronico {
    var tamanhoTela: Double
    var temCamera: Bool

    init(marca: String, modelo: String, preco: Double, tamanhoTela: Double, temCamera: Bool) {
        self.tamanhoTela = tamanhoTela
        self.temCamera = temCamera
        super.init(marca: marca, modelo: modelo, preco: preco)
    }

    override func exibirDetalhes() {
        super.exibirDetalhes()
        print("Tela: \(tamanhoTela)\" | Câmera: \(temCamera ? "Sim" : "Não")")
    }

    func tirarFoto() {
        if ligado && temCamera {
            print("Foto tirada com sucesso! 📸")
        } else {
            print("Não foi possível tirar foto (Dispositivo desligado ou sem câmera).")
        }
    }
}

class Notebook: DispositivoEletronico {
    var capacidadeArmazenamento: Int

    init(marca: String, modelo: String, preco: Double, capacidade: Int) {
        self.capacidadeArmazenamento = capacidade
        super.init(marca: marca, modelo: modelo, preco: preco)
    }

    override func exibirDetalhes() {
        super.exibirDetalhes()
        print("Armazenamento: \(capacidadeArmazenamento)GB")
    }
}

// 4. Implementação do Protocolo via Extensão
extension Notebook: Atualizavel {
    func atualizarSoftware() {
        print("Buscando atualizações para o Notebook \(modelo)... Sistema atualizado!")
    }
}

struct Acessorio {
    let nome: String
    let preco: Double
}


let meuiPhone = Smartphone(marca: "Apple", modelo: "iPhone 15", preco: 5000, tamanhoTela: 6.1, temCamera: true)
let meuDell = Notebook(marca: "Dell", modelo: "XPS 13", preco: 8000, capacidade: 512)

let inventario: [DispositivoEletronico] = [meuiPhone, meuDell]

for disp in inventario {
    disp.ligar()
    disp.exibirDetalhes()
    print("----------------")
}

meuDell.atualizarSoftware()
meuiPhone.tirarFoto()