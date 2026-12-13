class BrasilApiDeTeste
  def initialize(status, corpo = {})
    @status = status
    @corpo = corpo
  end

  def get(_uri)
    [ @status, @corpo.to_json ]
  end
end

RSpec.configure do |config|
  config.before { BrValidators::Consulta.cliente = BrasilApiDeTeste.new(404) }
  config.after { BrValidators::Consulta.cliente = nil }
end
