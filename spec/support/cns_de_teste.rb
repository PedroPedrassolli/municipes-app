module CnsDeTeste
  def self.gerar(semente)
    base = format("7%013d", semente)
    soma = base.chars.each_with_index.sum { |digito, posicao| digito.to_i * (15 - posicao) }
    verificador = (11 - (soma % 11)) % 11

    verificador == 10 ? gerar(semente + 10_000_000) : "#{base}#{verificador}"
  end
end
