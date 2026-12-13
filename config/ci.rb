CI.run do
  step "Preparação", "bin/setup --skip-server"
  step "Estilo do Ruby", "bin/rubocop"
  step "Gems com falha conhecida", "bin/bundler-audit check --update"
  step "JavaScript com falha conhecida", "bin/importmap audit"
  step "Análise de segurança", "bin/brakeman --quiet --no-pager --exit-on-warn --exit-on-error"
  step "Testes", "bundle exec rspec"
end
