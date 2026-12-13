module Acessibilidade
  AXE = Pathname(Gem.loaded_specs.fetch("axe-core-api").full_gem_path).join("node_modules/axe-core/axe.min.js").read
  NORMAS = %w[ wcag2a wcag2aa wcag21a wcag21aa wcag22aa best-practice ].freeze

  def problemas_de_acessibilidade
    page.execute_script(AXE) unless page.evaluate_script("typeof window.axe === 'object'")

    page.evaluate_async_script(<<~JS, NORMAS)
      const [normas, pronto] = arguments
      axe.run(document, { runOnly: { type: "tag", values: normas } }).then((resultado) => {
        pronto(resultado.violations.map((falha) => `${falha.id}: ${falha.nodes.map((no) => no.target.join(" ")).join(", ")}`))
      })
    JS
  end
end

RSpec.configure do |config|
  config.include Acessibilidade, type: :system
end
