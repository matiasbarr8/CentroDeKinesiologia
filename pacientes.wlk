import aparatos.*
import centroKinesio.*
class Paciente{
    const property edad
    var fortaleza
    var nivelDolor
    const property aparatosDePaciente = new Rutina()


    method nivelDolor() = nivelDolor

    method usar(aparato) {
        if (aparato.puedeSerUsadoPor(self)) {
            aparato.efectoEnPaciente(self)
        }
    }

    method disminuirDolorEn(cantidad) { nivelDolor = nivelDolor - cantidad}
    method subirFortalezaEn(cantidad) {fortaleza = fortaleza + cantidad}
    
}
class Resistente inherits Paciente{
    method accionAdicional() {
      fortaleza = fortaleza + aparatosDePaciente.size()
    }
}
class Caprichoso inherits Paciente{

}
class RapidaRecuperacion inherits Paciente{

}