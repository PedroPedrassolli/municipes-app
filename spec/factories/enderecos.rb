FactoryBot.define do
  factory :endereco do
    zipcode { "13465000" }
    address { "Rua Dom Pedro II" }
    complement { "120, casa 2" }
    neighborhood { "Centro" }
    city { "Americana" }
    state { "SP" }
  end
end
