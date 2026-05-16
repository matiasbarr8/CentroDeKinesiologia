import aparatos.*
import pacientes.*
class Rutina{
    const aparatos = []

    method agregarAparato(unAparato){
        aparatos.add(unAparato)
    }

    method puedeHacerLaRutina(unPaciente){
        return aparatos.all({a => a.puedeSerUsadoPor(unPaciente)})
    }

    method usarTodosLosAparatos(unPaciente){
        aparatos.forEach({a => unPaciente.usar(a)})
        unPaciente.accionAdicional()
    }
}