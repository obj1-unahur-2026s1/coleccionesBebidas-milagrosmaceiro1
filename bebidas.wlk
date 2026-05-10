object whisky {
  method rendimientoQueOtorga(dosisConsumida) = 0.9 ** dosisConsumida
}

object terere {
  method rendimientoQueOtorga(dosisConsumida) = 1.max(0.1 * dosisConsumida)
}

object cianuro {
  method rendimientoQueOtorga(dosisConsumida) = 0
}

object licuado {
  var nutrientes = [10, 20, 30]

  method rendimiento(cm3) {
    (nutrientes.sum()) * (cm3 / 1000)
  }

  method agregarNutriente(valor) {
    nutrientes.add(valor)
  }
}


object aguaSaborizada {
  var bebidaBase = whisky

  method rendimiento(cm3) {
    1 + bebidaBase.rendimiento(cm3 / 4)
  }
}

object coctel {
  var bebidas = []

  method rendimiento(cm3) {
    bebidas.map({ b => b.rendimiento(cm3 / b.size()) })
    bebidas.product()
  }

  method agregarBebida(bebida) {
    bebidas.add(bebida)
  }
}

//todas las bebidad entienden rendimiento(cm3), comparten la misma referencia
//hacia el objeto que sea.
//en la 1er parte de tito, todas las bebidas tmb entienden lo mismo,
//rendimiento(cantidad), aunque lo calculen distinto es lo correcto porque
//depende del comportamiento no del tipo 