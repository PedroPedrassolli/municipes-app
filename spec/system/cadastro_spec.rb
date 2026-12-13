RSpec.describe "Cadastro de munícipe" do
  before { sign_in create(:user) }

  it "formata os documentos, preenche o endereço pelo CEP e salva" do
    BrValidators::Consulta.cliente = BrasilApiDeTeste.new(
      200, cep: "13465000", state: "SP", city: "Americana", neighborhood: "Centro", street: "Rua Dom Pedro II"
    )

    visit new_municipe_path
    fill_in "Nome completo", with: "Maria da Silva"
    fill_in "E-mail", with: "maria@example.com"
    fill_in "CPF", with: "52998224725"
    fill_in "CNS", with: "700000000000013"
    fill_in "Telefone com DDD", with: "19998765432"
    fill_in "Data de nascimento", with: Date.new(1985, 4, 12)
    attach_file "Foto", file_fixture("foto.png")
    fill_in "CEP", with: "13465000"

    expect(page).to have_field("CPF", with: "529.982.247-25")
    expect(page).to have_field("Telefone com DDD", with: "(19) 99876-5432")
    expect(page).to have_text("Endereço preenchido pelo CEP")
    expect(page).to have_field("Logradouro", with: "Rua Dom Pedro II")
    expect(page).to have_select("Estado", selected: "SP")

    fill_in "Número e complemento", with: "120"
    click_button "Salvar"

    expect(page).to have_text("Cadastro salvo.")
    expect(page).to have_text("700 0000 0000 0013")
    expect(page).to have_text("Americana (SP)")
  end

  it "avisa quando o CEP não existe" do
    visit new_municipe_path
    fill_in "CEP", with: "99999999"

    expect(page).to have_text("CEP não encontrado")
  end
end
