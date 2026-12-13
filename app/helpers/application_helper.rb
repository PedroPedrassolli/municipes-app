module ApplicationHelper
  def campo(form, atributo, tipo = :text_field, dica: nil, **opcoes, &bloco)
    erros = form.object.errors.messages_for(atributo).map(&:upcase_first)
    opcoes[:aria] = aria_do_campo(form, atributo, dica, erros)
    entrada = bloco ? capture(opcoes, &bloco) : form.public_send(tipo, atributo, opcoes)

    tag.div(class: "campo") do
      safe_join([
        form.label(atributo),
        texto_do_campo(form, atributo, :dica, dica),
        entrada,
        texto_do_campo(form, atributo, :erro, erros.to_sentence)
      ].compact)
    end
  end

  def link_do_menu(texto, caminho)
    link_to texto, caminho, aria: { current: ("page" if current_page?(caminho)) }
  end

  private

  def aria_do_campo(form, atributo, dica, erros)
    descricoes = []
    descricoes << form.field_id(atributo, :dica) if dica
    descricoes << form.field_id(atributo, :erro) if erros.any?

    { describedby: descricoes.join(" ").presence, invalid: (true if erros.any?) }.compact
  end

  def texto_do_campo(form, atributo, tipo, texto)
    return if texto.blank?

    tag.p(texto, id: form.field_id(atributo, tipo), class: tipo)
  end
end
