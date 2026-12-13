require "prism"
require "zlib"

RSpec.describe "Convenções do código" do
  def arquivos(*padroes)
    padroes.flat_map { |padrao| Rails.root.glob(padrao) }.reject { |arquivo| arquivo.to_s.end_with?("db/schema.rb") }
  end

  it "não tem comentários no Ruby" do
    com_comentario = arquivos("{app,config,db,spec}/**/*.rb", "Gemfile", "Rakefile", "config.ru")
      .select { |arquivo| Prism.parse_file(arquivo.to_s).comments.any? }

    expect(com_comentario).to be_empty
  end

  it "não tem comentários nas views, no JavaScript, no CSS e nos YAML" do
    padroes = {
      "app/views/**/*.erb" => /<%#|<!--/,
      "app/javascript/**/*.js" => %r{^\s*//|/\*},
      "app/assets/stylesheets/**/*.css" => %r{/\*},
      "{config,.github}/**/*.yml" => /^\s*#(?!.*(zizmor:|shellcheck))/
    }

    com_comentario = padroes.flat_map { |padrao, comentario| arquivos(padrao).select { |arquivo| arquivo.read.match?(comentario) } }

    expect(com_comentario).to be_empty
  end

  it "não usa o que a CSP e os Trusted Types bloqueiam" do
    perigosos = arquivos("app/javascript/**/*.js").select { |arquivo| arquivo.read.match?(/innerHTML|outerHTML|insertAdjacentHTML|document\.write|eval\(/) }
    inline = arquivos("app/views/**/*.erb").select { |arquivo| arquivo.read.match?(/\sstyle=|<script/) }

    expect(perigosos + inline).to be_empty
  end

  it "cabe no orçamento de tamanho, comprimido com gzip" do
    tamanho = ->(padrao) { arquivos(padrao).sum { |arquivo| Zlib.gzip(arquivo.read, level: 9).bytesize } }

    expect(tamanho.call("app/assets/stylesheets/**/*.css")).to be <= 3.kilobytes
    expect(tamanho.call("app/javascript/**/*.js")).to be <= 2.kilobytes
  end
end
