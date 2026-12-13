FactoryBot.define do
  factory :user do
    sequence(:email) { |numero| "equipe#{numero}@example.com" }
    password { "uma senha comprida" }
  end
end
