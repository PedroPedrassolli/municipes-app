FactoryBot.define do
  factory :municipe do
    name { "Maria da Silva" }
    sequence(:email) { |numero| "municipe#{numero}@example.com" }
    cpf { FFaker::IdentificationBR.cpf }
    sequence(:cns) { |numero| CnsDeTeste.gerar(numero) }
    sequence(:phone) { |numero| format("1199%07d", numero) }
    birthdate { Date.new(1985, 4, 12) }
    status { true }
    photo { Rack::Test::UploadedFile.new(Rails.root.join("spec/fixtures/files/foto.png"), "image/png") }
    endereco { association :endereco, municipe: instance, strategy: :build }
  end
end
