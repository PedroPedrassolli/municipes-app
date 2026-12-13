RSpec.describe "Munícipes" do
  let(:atributos) do
    {
      name: "João Pereira", email: "joao@example.com", cpf: "529.982.247-25", cns: "700 0000 0000 0013",
      phone: "(19) 99876-5432", birthdate: "1990-03-15", status: "true",
      photo: fixture_file_upload("foto.png", "image/png"),
      endereco_attributes: {
        zipcode: "13465-000", address: "Rua Dom Pedro II", complement: "120",
        neighborhood: "Centro", city: "Americana", state: "SP"
      }
    }
  end

  it "manda quem não entrou para a tela de entrada" do
    get root_path

    expect(response).to redirect_to(new_user_session_path)
  end

  context "depois de entrar" do
    before { sign_in create(:user) }

    describe "GET /" do
      it "lista os cadastrados em ordem alfabética" do
        create(:municipe, name: "Zélia Prado")
        create(:municipe, name: "Ana Costa")

        get root_path

        expect(response).to have_http_status(:ok)
        expect(response.body.index("Ana Costa")).to be < response.body.index("Zélia Prado")
      end

      it "convida a fazer o primeiro cadastro quando a lista está vazia" do
        get root_path

        expect(response.body).to include("Nenhum munícipe cadastrado ainda.")
      end
    end

    describe "GET /municipes/:id" do
      it "mostra os dados formatados" do
        municipe = create(:municipe, cpf: "52998224725")

        get municipe_path(municipe)

        expect(response).to have_http_status(:ok)
        expect(response.body).to include("529.982.247-25")
      end
    end

    describe "GET /municipes/new" do
      it "mostra o formulário com o endereço" do
        get new_municipe_path

        expect(response).to have_http_status(:ok)
        expect(response.body).to include("municipe[endereco_attributes][zipcode]")
      end
    end

    describe "GET /municipes/:id/edit" do
      it "mostra o formulário preenchido" do
        municipe = create(:municipe)

        get edit_municipe_path(municipe)

        expect(response).to have_http_status(:ok)
        expect(response.body).to include(municipe.email)
      end
    end

    describe "POST /municipes" do
      it "salva o munícipe com o endereço e a foto" do
        expect { post municipes_path, params: { municipe: atributos } }
          .to change(Municipe, :count).by(1).and change(Endereco, :count).by(1)

        municipe = Municipe.last
        expect(response).to redirect_to(municipe_path(municipe))
        expect(municipe.cpf).to eq("52998224725")
        expect(municipe.photo).to be_attached
      end

      it "mostra os erros ao lado dos campos e não salva" do
        expect { post municipes_path, params: { municipe: atributos.merge(cpf: "") } }
          .not_to change(Municipe, :count)

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include("CPF não pode ficar em branco", 'aria-invalid="true"')
      end
    end

    describe "PATCH /municipes/:id" do
      let(:municipe) { create(:municipe) }

      it "atualiza e mantém a foto" do
        patch municipe_path(municipe), params: { municipe: { name: "Maria Souza" } }

        expect(response).to redirect_to(municipe_path(municipe))
        expect(municipe.reload.name).to eq("Maria Souza")
        expect(municipe.photo).to be_attached
      end

      it "mostra os erros quando o dado novo é inválido" do
        patch municipe_path(municipe), params: { municipe: { email: "errado" } }

        expect(response).to have_http_status(:unprocessable_content)
        expect(response.body).to include("E-mail não é válido")
      end
    end
  end
end
