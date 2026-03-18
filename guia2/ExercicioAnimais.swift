class Animal {
    func fazerSom() {
        print("O animal faz um som.")
    }
}

class Cachorro: Animal {
    override func fazerSom() {
        print("Au Au! 🐶")
    }
}

let meuDog = Cachorro()
meuDog.fazerSom() // Polimorfismo em ação