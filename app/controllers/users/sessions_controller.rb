module Users
  class SessionsController < Devise::SessionsController
    TENTATIVAS = ActiveSupport::Cache::MemoryStore.new

    rate_limit to: 10, within: 3.minutes, only: :create, store: TENTATIVAS,
               with: -> { redirect_to new_user_session_path, alert: "Muitas tentativas. Espere alguns minutos e tente de novo." }
  end
end
