Feature: Sign in to Biser-Test
  Users should be able to login from this page

  @signin-as-dejan-zivanovic
  Scenario: Sign in as Dejan Zivanovic
    Given I go to SignIn Page
    And I should be on SignIn Page
    And I enter password email and password for user Dejan Zivanovic
    Then I click LogIn
    Then I should be loged in 

   @sign-as-dejan-zivanovic-example2
   Scenario: Sign in as Dejan Zivanovic Example 2
    Given I go to SignIn Page
    When I enter login information
    
      | email    | dejan.zivanovic@live.com  |
      | password | q1w2e3r4 |
    
    Then I should be loged in
      