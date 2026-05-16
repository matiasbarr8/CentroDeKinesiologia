class Aparato{
    method puedeSerUsadoPor(unPaciente) = true
    method efectoEnPaciente(unPaciente)
}
class Magneto inherits Aparato {

    override method efectoEnPaciente(unPaciente) {
        unPaciente.disminuirDolorEn(unPaciente.nivelDolor() * 0.10)
    }
}
class Bicicleta inherits Aparato {

    override method puedeSerUsadoPor(unPaciente) { return unPaciente.edad() > 8 }

    override method efectoEnPaciente(unPaciente) {
        unPaciente.disminuirDolorEn(4)
        unPaciente.subirFortalezaEn(3)
    }
}
class Minitramp inherits Aparato {

    override method puedeSerUsadoPor(unPaciente) { return unPaciente.nivelDolor() < 20 }

    override method efectoEnPaciente(unPaciente) {
        unPaciente.subirFortalezaEn(unPaciente.edad() * 0.10)
    }
}