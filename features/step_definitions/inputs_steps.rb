require 'selenium-webdriver'
require 'date'

Given('I am on the inputs page') do
  @driver.navigate.to 'https://playwright-playground.com/basic/inputs'
  @driver.manage.window.maximize
end

When('I inform the Username {string}') do |username|
  @driver.find_element(:id, 'username').send_keys(username)
end

When('I fill these fields:') do |fields|
  @inputs = fields.hashes

  @inputs.each do |row|
    field = @driver.find_element(:id, row['field'])
    value = row['value']

    if row['field'] == 'date'
      @driver.execute_script("document.getElementById('date').value = '#{value}'")
    elsif row['field'] == 'range'
      field.send_keys(:home)
      value.to_i.times { field.send_keys(:arrow_right) }
    else
      field.send_keys(value)
    end
  end
end

Then('it should have {string} in the result text') do |expected_text|
  actual_text = @driver.find_element(:class, 'result').text

  raise "Esperava '#{expected_text}', mas encontrei '#{actual_text}'" unless
    actual_text.include?(expected_text)
end

Then('the form fields should match their values') do
  @inputs.each do |row|
    actual = @driver.find_element(:id, row['field']).property('value')
    expected = row['value']

    raise "Campo #{row['field']}: esperado '#{expected}', encontrado '#{actual}'" unless actual == expected
  end
end