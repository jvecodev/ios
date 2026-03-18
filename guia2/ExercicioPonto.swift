struct Ponto {
    var x: Int
    var y: Int
}

var p1 = Ponto(x: 0, y: 0)
var p2 = p1 
p2.x = 10
print(p1.x) // 0

class PontoClass { var x = 0 }
var c1 = PontoClass()
var c2 = c1 
c2.x = 10
print(c1.x) // 10