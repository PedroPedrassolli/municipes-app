source "https://rubygems.org"

gem "rails", "~> 8.1.4"
gem "propshaft"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"
gem "importmap-rails"
gem "stimulus-rails"
gem "bootsnap", require: false
gem "devise", "~> 5.0"
gem "br_validators", "~> 0.3", require: %w[ br_validators br_validators/consulta ]

group :development, :test do
  gem "debug", platforms: %i[ mri ], require: "debug/prelude"
  gem "brakeman", require: false
  gem "bundler-audit", require: false
  gem "rubocop-rails-omakase", require: false
  gem "rspec-rails", "~> 8.0"
  gem "factory_bot_rails"
  gem "ffaker"
end

group :development do
  gem "web-console"
end

group :test do
  gem "shoulda-matchers", "~> 6.5"
  gem "simplecov", require: false
  gem "capybara"
  gem "cuprite"
  gem "axe-core-api", require: false
end
