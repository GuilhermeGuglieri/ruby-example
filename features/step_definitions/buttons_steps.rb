require 'selenium-webdriver'


Given('I am on the Buttons page') do
  @driver.navigate.to "https://playwright-playground.com/basic/buttons"
  @driver.manage.window.maximize
end

When('I click the {string} button') do |button_text|
  @driver.find_element(:xpath, "//button[normalize-space()='#{button_text}']").click
end

Then('the result should contain {string}') do |expected_text|
  actual_text = @driver.find_element(:css, '[data-testid="button-result"]').text
  raise "Expected '#{expected_text}', got '#{actual_text}'" unless actual_text.include?(expected_text)
end

When('I double click the {string} button') do |button_text|
  button = @driver.find_element(:xpath, "//button[normalize-space()='#{button_text}']")
  @driver.action.double_click(button).perform
end

When('I right click the {string} button') do |button_text|
  button = @driver.find_element(:xpath, "//button[normalize-space()='#{button_text}']")
  @driver.action.context_click(button).perform
end

Then('the {string} should be disabled') do |button_text|
  button = @driver.find_element(:xpath, "//button[normalize-space()='#{button_text}']")
  raise "#{button_text} should be disabled" if button.enabled?
end




