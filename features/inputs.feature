Feature: Inputs

    Scenario: Type a Username
        Given I am on the inputs page
        When I inform the Username "tester123"
        Then it should have "You entered: tester123" in the result text