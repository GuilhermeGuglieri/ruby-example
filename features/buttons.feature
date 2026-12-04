Feature: Buttons

  Scenario Outline: Clicking an enabled button shows its result
    Given I am on the Buttons page
    When I click the "<button>" button
    Then the result should contain "<expected_text>"

    Examples:
      | button         | expected_text            |
      | Click me       | Button clicked           |
      | Primary action | Primary button clicked   |

  Scenario: Disabled button cannot be clicked
    Given I am on the Buttons page
    Then the "Disabled button" should be disabled


  Scenario: Double click button
    Given I am on the Buttons page
    When I double click the "Double click me" button
    Then the result should contain "Double click detected"

  Scenario: Right click button
    Given I am on the Buttons page
    When I right click the "Right click me" button
    Then the result should contain "Right click detected"