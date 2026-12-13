class CepsController < ApplicationController
  CAMPOS = %w[ cep street neighborhood city state ].freeze

  rate_limit to: 30, within: 1.minute

  def show
    endereco = Rails.cache.fetch([ "cep", params[:id] ], expires_in: 1.week, skip_nil: true) do
      BrValidators::Consulta.cep(params[:id])
    end

    if endereco
      render json: endereco.slice(*CAMPOS)
    else
      head :not_found
    end
  rescue BrValidators::Consulta::Erro
    head :service_unavailable
  end
end
