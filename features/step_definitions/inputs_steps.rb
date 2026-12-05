require 'selenium-webdriver'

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

    if field.attribute('type') == 'range'
      field.send_keys(:home)
      row['input'].to_i.times { field.send_keys(:arrow_right) }
    else
      field.send_keys(row['input'])
    end
  end
end

Then('it should have {string} in the result text') do |expected_text|
  actual_text = @driver.find_element(:class, 'result').text

  raise "Esperava '#{expected_text}', mas encontrei '#{actual_text}'" unless
    actual_text.include?(expected_text)
end

Then('the fields should match the expected values') do
  @inputs.each do |row|
    actual = @driver.find_element(:id, row['field']).property('value')
    expected = row['expected']

    raise "Campo #{row['field']}: esperado '#{expected}', encontrado '#{actual}'" unless actual == expected
  end
end