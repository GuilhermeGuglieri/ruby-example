require 'selenium-webdriver'


Given('I am on the inputs page') do
  @driver.navigate.to "https://playwright-playground.com/basic/inputs"
  @driver.manage.window.maximize
end

When('I inform the Username {string}') do |username|
  @driver.find_element(:id, 'username').send_keys(username)
end

Then('it should have {string} in the result text') do |expected_text|
  actual_text = @driver.find_element(:css, '[data-testid="username-result"]').text
  raise "Esperava '#{expected_text}', mas encontrei '#{actual_text}'" unless actual_text.include?(expected_text)
end