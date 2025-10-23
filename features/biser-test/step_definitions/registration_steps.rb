Given(/^I am at the Sign in page$/) do
  visit SignInPage
end

Given(/^I click Register button$/) do
  
  on (SignInPage) do |page|
            page.registration
    end
end

Then(/^I should be on the Registration page$/) do
  
  on (RegistrationPage) do |page|
    page.text.should include "Registracija"
  end
  
end


Then(/^I click Register$/) do
  on (RegistrationPage) do |page|
            page.registration
    end
end

Then(/^I should be registered$/) do
   on (OutputPage) do |page|
            page.text.should include "Računi"
    end
end

When(/^The following data is entered$/) do |table|
   data=table.rows_hash
   on (RegistrationPage) do |page|
      page.user_email=data['email']
      page.user_password=data['password']
      page.confirm_password=data['confirm password']
      page.company_name=data['company name']
      page.company_vat=data['company VAT']
    end
end

