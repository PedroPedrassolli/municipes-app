RSpec.describe Endereco do
  subject(:endereco) { build(:endereco, municipe: build(:municipe)) }

  it { is_expected.to validate_presence_of(:zipcode) }
  it { is_expected.to validate_presence_of(:address) }
  it { is_expected.to validate_presence_of(:complement) }
  it { is_expected.to validate_presence_of(:neighborhood) }
  it { is_expected.to validate_presence_of(:city) }
  it { is_expected.to validate_presence_of(:state) }

  it "guarda o CEP só com os dígitos e a UF em maiúsculas" do
    endereco.zipcode = "13465-000"
    endereco.state = " sp "

    expect([ endereco.zipcode, endereco.state ]).to eq([ "13465000", "SP" ])
  end

  it "recusa CEP inválido" do
    endereco.zipcode = "00000-000"

    expect(endereco).not_to be_valid
    expect(endereco.errors).to be_of_kind(:zipcode, :cep_invalid)
  end

  it "recusa UF que não existe" do
    endereco.state = "XX"

    expect(endereco).not_to be_valid
    expect(endereco.errors).to be_of_kind(:state, :inclusion)
  end
end
