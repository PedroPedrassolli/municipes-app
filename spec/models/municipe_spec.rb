RSpec.describe Municipe do
  subject(:municipe) { build(:municipe) }

  it "é válido com os dados da fábrica" do
    expect(municipe).to be_valid
  end

  describe "campos obrigatórios" do
    it { is_expected.to validate_presence_of(:name) }
    it { is_expected.to validate_presence_of(:cpf) }
    it { is_expected.to validate_presence_of(:cns) }
    it { is_expected.to validate_presence_of(:email) }
    it { is_expected.to validate_presence_of(:birthdate) }
    it { is_expected.to validate_presence_of(:phone) }
    it { is_expected.to validate_presence_of(:endereco) }

    it "exige a foto" do
      municipe.photo = nil

      expect(municipe).not_to be_valid
      expect(municipe.errors).to be_of_kind(:photo, :blank)
    end
  end

  describe "normalização" do
    it "guarda CPF, CNS e telefone só com os dígitos" do
      municipe = build(:municipe, cpf: "529.982.247-25", cns: "700 0000 0000 0013", phone: "(19) 99876-5432")

      expect([ municipe.cpf, municipe.cns, municipe.phone ]).to eq([ "52998224725", "700000000000013", "19998765432" ])
    end

    it "tira espaços sobrando do nome e deixa o e-mail em minúsculas" do
      municipe = build(:municipe, name: "  Maria   da Silva ", email: " Maria@Example.COM ")

      expect([ municipe.name, municipe.email ]).to eq([ "Maria da Silva", "maria@example.com" ])
    end
  end

  describe "formatos" do
    it "aceita nome com acento e apóstrofo" do
      expect(build(:municipe, name: "José D'Ávila")).to be_valid
    end

    {
      name: [ "Maria", :invalid ],
      email: [ "maria@", :invalid ],
      cpf: [ "529.982.247-24", :cpf_invalid ],
      cns: [ "700 0000 0000 0014", :cns_invalid ],
      phone: [ "(00) 99876-5432", :telefone_invalid ]
    }.each do |campo, (valor, erro)|
      it "recusa #{campo} #{valor.inspect}" do
        municipe = build(:municipe, campo => valor)

        expect(municipe).not_to be_valid
        expect(municipe.errors).to be_of_kind(campo, erro)
      end
    end
  end

  describe "data de nascimento" do
    it "aceita ontem" do
      expect(build(:municipe, birthdate: Date.yesterday)).to be_valid
    end

    [ Date.tomorrow, 121.years.ago.to_date ].each do |data|
      it "recusa #{data}" do
        municipe = build(:municipe, birthdate: data)

        expect(municipe).not_to be_valid
        expect(municipe.errors).to be_of_kind(:birthdate, :fora_do_intervalo)
      end
    end
  end

  describe "duplicados" do
    %i[ cpf cns email phone ].each do |campo|
      it "recusa #{campo} já cadastrado" do
        existente = create(:municipe)
        novo = build(:municipe, campo => existente.public_send(campo))

        expect(novo).not_to be_valid
        expect(novo.errors).to be_of_kind(campo, :taken)
      end
    end
  end

  describe "foto" do
    it "recusa arquivo que não é imagem" do
      municipe.photo.attach(io: StringIO.new("texto"), filename: "documento.txt", content_type: "text/plain")

      expect(municipe).not_to be_valid
      expect(municipe.errors).to be_of_kind(:photo, :formato)
    end

    it "recusa foto acima de 5 MB" do
      conteudo = file_fixture("foto.png").binread + ("\0" * Municipe::TAMANHO_MAXIMO_DA_FOTO)
      municipe.photo.attach(io: StringIO.new(conteudo), filename: "grande.png", content_type: "image/png")

      expect(municipe).not_to be_valid
      expect(municipe.errors).to be_of_kind(:photo, :tamanho)
    end
  end
end
