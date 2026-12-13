require_relative "boot"

require "rails"
require "active_model/railtie"
require "active_job/railtie"
require "active_record/railtie"
require "active_storage/engine"
require "action_controller/railtie"
require "action_view/railtie"

Bundler.require(*Rails.groups)

module MunicipesApp
  class Application < Rails::Application
    config.load_defaults 8.1
    config.autoload_lib(ignore: %w[ assets tasks ])

    config.i18n.default_locale = :"pt-BR"
    config.time_zone = "Brasilia"

    config.action_view.field_error_proc = proc { |html_tag, _instance| html_tag }

    config.action_dispatch.default_headers = {
      "X-Frame-Options" => "DENY",
      "X-Content-Type-Options" => "nosniff",
      "Referrer-Policy" => "strict-origin-when-cross-origin",
      "Cross-Origin-Opener-Policy" => "same-origin",
      "Permissions-Policy" => "camera=(), microphone=(), geolocation=(), payment=(), usb=(), browsing-topics=()"
    }

    config.generators do |gerador|
      gerador.test_framework :rspec
      gerador.system_tests nil
    end
  end
end
