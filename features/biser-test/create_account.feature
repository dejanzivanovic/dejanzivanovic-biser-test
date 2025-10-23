Feature: Create Account on Biser Test
  Users should be able to create Account

  @create-account-test
  Scenario: Sign in as Dejan Zivanovic and create Account
    Given I go to SignIn Page
    And I should be on SignIn Page
    And I enter password email and password for user Dejan Zivanovic
    Then I click LogIn
    Then I should be loged in 
    And I click New Account
    Then I should be on the New Account page
    And then I enter following data for Account

      | account name    | PartnerTEST         |
      | description     | Account for testing |      
      | quantity        | 5                   |      
      | price           | 5.99 				  |      
      | final discount  | 2					  | 
    
    And then I click Create Account
    Then new account should be added
    