import { Controller } from "@hotwired/stimulus"

const MENSAGENS = {
  procurando: "Procurando o CEP…",
  achou: "Endereço preenchido pelo CEP. Confira e informe o número.",
  naoAchou: "CEP não encontrado. Preencha o endereço à mão.",
  falhou: "Não deu para consultar o CEP agora. Preencha o endereço à mão."
}

export default class extends Controller {
  static targets = ["cep", "logradouro", "bairro", "cidade", "estado", "situacao"]

  async consultar() {
    const cep = this.cepTarget.value.replace(/\D/g, "")
    if (cep.length !== 8) return

    this.cepPedido = cep
    this.avisar(MENSAGENS.procurando)

    try {
      const resposta = await fetch(`/ceps/${cep}`, { headers: { Accept: "application/json" } })
      if (cep !== this.cepPedido) return

      if (resposta.ok) {
        this.preencher(await resposta.json())
      } else {
        this.avisar(resposta.status === 404 ? MENSAGENS.naoAchou : MENSAGENS.falhou)
      }
    } catch {
      this.avisar(MENSAGENS.falhou)
    }
  }

  preencher(endereco) {
    this.logradouroTarget.value = endereco.street ?? ""
    this.bairroTarget.value = endereco.neighborhood ?? ""
    this.cidadeTarget.value = endereco.city ?? ""
    this.estadoTarget.value = endereco.state ?? ""
    this.avisar(MENSAGENS.achou)
  }

  avisar(mensagem) {
    this.situacaoTarget.textContent = mensagem
  }
}
