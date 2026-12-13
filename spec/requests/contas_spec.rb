RSpec.describe "Contas da equipe" do
  let(:usuario) { create(:user, password: "uma senha comprida") }
  let(:senha_errada) { { user: { email: usuario.email, password: "senha errada demais" } } }

  after { Users::SessionsController::TENTATIVAS.clear }

  it "mostra a tela de entrada" do
    get new_user_session_path

    expect(response).to have_http_status(:ok)
  end

  it "entra com e-mail e senha certos" do
    post user_session_path, params: { user: { email: usuario.email, password: "uma senha comprida" } }

    expect(response).to redirect_to(root_path)
  end

  it "recusa senha errada" do
    post user_session_path, params: senha_errada

    expect(response).to have_http_status(:unprocessable_content)
    expect(response.body).to include("E-mail ou senha inválidos.")
  end

  it "segura quem erra a senha muitas vezes seguidas" do
    11.times { post user_session_path, params: senha_errada }

    expect(response).to redirect_to(new_user_session_path)
    expect(flash[:alert]).to eq("Muitas tentativas. Espere alguns minutos e tente de novo.")
  end

  it "volta para a tela de entrada ao sair" do
    sign_in usuario

    delete destroy_user_session_path

    expect(response).to redirect_to(new_user_session_path)
  end

  it "cria uma conta" do
    expect { post user_registration_path, params: { user: { email: "nova@example.com", password: "outra senha comprida" } } }
      .to change(User, :count).by(1)
  end

  it "mostra a tela da conta" do
    sign_in usuario

    get edit_user_registration_path

    expect(response).to have_http_status(:ok)
  end
end
