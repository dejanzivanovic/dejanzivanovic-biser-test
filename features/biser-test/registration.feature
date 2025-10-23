Feature: Regitration to Biser Test
	User should be able to regiter on the Biser Test

      @register-dejan-zivanovic
      Scenario: Register user Dejan Zivanovic with input options
      
      Given I am at the Sign in page
      And I click Register button
      Then I should be on the Registration page

      When The following data is entered

      | email           | dejan.zivanovic@live.com      |
      | password        | q1w2e3r4 |      
      | confirm password| q1w2e3r4 |      
      | company name    | Dea |      
      | company VAT     | 01234567891| 
      
      Then I click Register 
      Then I should be registered  
     
  
