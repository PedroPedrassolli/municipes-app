require "capybara/cuprite"

Capybara.register_driver(:navegador) do |app|
  Capybara::Cuprite::Driver.new(
    app,
    window_size: [ 1280, 900 ],
    browser_options: { "no-sandbox" => nil },
    process_timeout: 30,
    timeout: 15,
    js_errors: true
  )
end

Capybara.server = :puma, { Silent: true }

RSpec.configure do |config|
  config.before(:each, type: :system) do
    driven_by :navegador
  end
end
