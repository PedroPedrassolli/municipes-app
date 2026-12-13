RSpec.describe "Consulta de CEP" do
  let(:cabecalhos) { { "Accept" => "application/json" } }

  it "responde 401 para quem não entrou" do
    get cep_path("13465000"), headers: cabecalhos

    expect(response).to have_http_status(:unauthorized)
  end

  context "depois de entrar" do
    before { sign_in create(:user) }

    it "devolve o endereço que a BrasilAPI achou" do
      BrValidators::Consulta.cliente = BrasilApiDeTeste.new(
        200, cep: "13465000", state: "SP", city: "Americana", neighborhood: "Centro",
             street: "Rua Dom Pedro II", service: "viacep"
      )

      get cep_path("13465-000"), headers: cabecalhos

      expect(response.parsed_body).to eq(
        "cep" => "13465000", "state" => "SP", "city" => "Americana",
        "neighborhood" => "Centro", "street" => "Rua Dom Pedro II"
      )
    end

    it "responde 404 quando o CEP não existe" do
      get cep_path("99999999"), headers: cabecalhos

      expect(response).to have_http_status(:not_found)
    end

    it "responde 404 sem consultar quando o CEP é inválido" do
      BrValidators::Consulta.cliente = nil

      get cep_path("123"), headers: cabecalhos

      expect(response).to have_http_status(:not_found)
    end

    it "responde 503 quando a BrasilAPI está fora do ar" do
      BrValidators::Consulta.cliente = BrasilApiDeTeste.new(500)

      get cep_path("13465000"), headers: cabecalhos

      expect(response).to have_http_status(:service_unavailable)
    end
  end
end
