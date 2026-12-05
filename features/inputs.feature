Feature: Inputs

  Scenario: Type a Username
    Given I am on the inputs page
    When I inform the Username "tester123"
    Then it should have "You entered: tester123" in the result text

  Scenario: Fill the other inputs
    Given I am on the inputs page
    When I fill these fields:
        | field    | input                | expected             |
        | email    | tester@testerabc.com | tester@testerabc.com |
        | password | tester@1133          | tester@1133          |
        | number   | 114477               | 114477               |
        | date     | 12/05/2026           | 2026-12-05           |
        | range    | 80                   | 80                   |
    Then the fields should match the expected values