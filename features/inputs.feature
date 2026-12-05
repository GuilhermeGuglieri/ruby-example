Feature: Inputs

  Scenario: Type a Username
    Given I am on the inputs page
    When I inform the Username "tester123"
    Then it should have "You entered: tester123" in the result text

  Scenario: Fill the other inputs
    Given I am on the inputs page
    When I fill these fields:
      | field    | value                |
      | email    | tester@testerabc.com |
      | password | tester@1133          |
      | number   | 114477               |
      | range    | 80                   |
      | date     | 2026-12-05           |
    Then the form fields should match their values