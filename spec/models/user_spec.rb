RSpec.describe User do
  it "exige senha com pelo menos 12 caracteres" do
    usuario = build(:user, password: "onze letras")

    expect(usuario).not_to be_valid
    expect(usuario.errors).to be_of_kind(:password, :too_short)
  end
end
