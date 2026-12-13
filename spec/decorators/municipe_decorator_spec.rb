RSpec.describe MunicipeDecorator do
  subject(:decorado) { described_class.new(municipe) }

  let(:municipe) do
    build(:municipe, cpf: "52998224725", cns: "700000000000013", phone: "19998765432",
                     birthdate: Date.new(1985, 4, 12), endereco: build(:endereco, zipcode: "13465000"))
  end

  it "formata os documentos, o telefone e o CEP" do
    expect([ decorado.cpf, decorado.cns, decorado.phone, decorado.zipcode ])
      .to eq([ "529.982.247-25", "700 0000 0000 0013", "(19) 99876-5432", "13465-000" ])
  end

  it "escreve a data de nascimento no formato brasileiro" do
    expect(decorado.birthdate).to eq("12/04/1985")
  end

  it "escreve a situação por extenso" do
    expect(decorado.status).to eq("Ativo")

    municipe.status = false
    expect(decorado.status).to eq("Inativo")
  end

  it "repassa o resto para o munícipe" do
    expect(decorado.name).to eq(municipe.name)
  end
end
