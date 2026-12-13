RSpec.describe "Acessibilidade" do
  it "tela de entrada" do
    visit new_user_session_path

    expect(problemas_de_acessibilidade).to be_empty
  end

  it "tela de criar conta" do
    visit new_user_registration_path

    expect(problemas_de_acessibilidade).to be_empty
  end

  context "depois de entrar" do
    let!(:municipe) { create(:municipe) }

    before { sign_in create(:user) }

    it "lista" do
      visit root_path

      expect(problemas_de_acessibilidade).to be_empty
    end

    it "ficha do munícipe" do
      visit municipe_path(municipe)

      expect(problemas_de_acessibilidade).to be_empty
    end

    it "formulário com erros" do
      visit edit_municipe_path(municipe)
      fill_in "CPF", with: "11111111111"
      click_button "Salvar"

      expect(page).to have_text("Corrija 1 problema para salvar")
      expect(problemas_de_acessibilidade).to be_empty
    end

    it "minha conta" do
      visit edit_user_registration_path

      expect(problemas_de_acessibilidade).to be_empty
    end
  end
end
