require 'selenium-webdriver'

Before do
  browser = ENV.fetch('BROWSER', 'chrome').downcase

  case browser
  when 'chrome'
    options = Selenium::WebDriver::Chrome::Options.new
    if ENV['CI']
      options.add_argument('--headless=new')
      options.add_argument('--no-sandbox')
      options.add_argument('--disable-dev-shm-usage')
    end
    @driver = Selenium::WebDriver.for(:chrome, options: options)
  when 'firefox'
    options = Selenium::WebDriver::Firefox::Options.new
    options.add_argument('-headless') if ENV['CI']
    @driver = Selenium::WebDriver.for(:firefox, options: options)
  else
    raise "BROWSER precisa ser chrome ou firefox; recebido: #{browser}"
  end
end

After do
  @driver&.quit
end