object neo {
    var energia = 100

    method energia() = energia

    method saltar() {energia = energia/2}

    method vitalidad() = energia/10

    method esElegido() = true

}

object morfeo {
  
    var vitalidad = 8
    var estaCansado = true


    method saltar() { 
        vitalidad = vitalidad - 1 
        if(estaCansado) estaCansado = false 
    }

    method esElegido() = false

    method vitalidad() = vitalidad
}

object trinity {
  
  method vitalidad() = 0

  method saltar() {}

  method esElegido() = false
}