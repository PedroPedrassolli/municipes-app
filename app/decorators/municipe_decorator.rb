class MunicipeDecorator
  attr_reader :municipe

  delegate_missing_to :municipe

  def initialize(municipe)
    @municipe = municipe
  end

  def cpf
    BrValidators::CPF.format(municipe.cpf)
  end

  def cns
    BrValidators::CNS.format(municipe.cns)
  end

  def phone
    BrValidators::Telefone.format(municipe.phone)
  end

  def birthdate
    I18n.l(municipe.birthdate)
  end

  def status
    municipe.status? ? "Ativo" : "Inativo"
  end

  def zipcode
    BrValidators::CEP.format(municipe.endereco.zipcode)
  end
end
