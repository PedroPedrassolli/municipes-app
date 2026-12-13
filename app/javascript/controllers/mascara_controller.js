import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = { formatos: Array }

  connect() {
    this.formatar()
  }

  formatar() {
    const digitos = this.element.value.replace(/\D/g, "")
    const formato = this.formatosValue.find((opcao) => vagas(opcao) >= digitos.length) ?? this.formatosValue.at(-1)
    this.element.value = aplicar(formato, digitos)
  }
}

function vagas(formato) {
  return formato.split("#").length - 1
}

function aplicar(formato, digitos) {
  let resultado = ""
  let usados = 0

  for (const caractere of formato) {
    if (usados === digitos.length) break

    if (caractere === "#") {
      resultado += digitos[usados]
      usados += 1
    } else {
      resultado += caractere
    }
  }

  return resultado
}
