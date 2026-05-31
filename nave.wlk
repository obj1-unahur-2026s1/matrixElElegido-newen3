import pasajeros.*
object nave {
    const pasajeros = #{}

    method agregarPasajero(pasajero) { pasajeros.add(pasajero)}

    //devuelve la cantidad de pasajeros de la nave
    method cantidadPasajeros() = pasajeros.size()
    //devuelve el pasajero con mas vitalidad
    method pasajeroConMasVitalidad() = pasajeros.max({p => p.vitalidad()})

    method pasajeroConMenosVitalidad() = pasajeros.min({p => p.vitalidad()})
    
    method estaEquilibradaEnVitalidad() = self.pasajeroConMasVitalidad().vitalidad() < self.pasajeroConMenosVitalidad().vitalidad() * 2

    method estaElElegido() = pasajeros.contains(neo)

    method naveChoca() { self.todosSaltan() self.vaciarNave() }

    method acelerar() { self.saltanTodosMenosElElegido()}

    method todosSaltan() {pasajeros.forEach({p => p.saltar()})}

    method vaciarNave() {pasajeros.clear()}

    method saltanTodosMenosElElegido() { pasajeros.forEach({ p => if(!p.esElegido()) p.saltar() }) }

}