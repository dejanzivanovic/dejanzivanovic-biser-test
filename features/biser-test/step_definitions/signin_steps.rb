Given(/^I go to SignIn Page$/) do
  visit SignInPage
end

Given(/^I enter password email and password for user Dejan Zivanovic$/) do
  on (SignInPage) do |page|
  					page.user_email='dejan.zivanovic@live.com'
  					page.user_password='q1w2e3r4'
  	end
end

Then(/^I click LogIn$/) do
  on (SignInPage) do |page|
  					page.commit
  	end
end


Then(/^I should be loged in$/) do
  on (OutputPage) do |page|
            page.text.should include "Računi"
    end
end

When(/^I enter login information$/) do |table|
  # table is a Cucumber::Ast::Table
  data=table.rows_hash
  on (SignInPage) do |page|
  		page.user_email=data['email']
  		page.user_password=data['password']
  	end
end

Given(/^I should be on SignIn Page$/) do
  on (SignInPage) do |page|
    page.text.should include "Dobrodošli u Biser"
  end
end

