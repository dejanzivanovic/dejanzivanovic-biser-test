Then(/^I click New Account$/) do 
  on (OutputPage) do |page|
  	page.new_account	
  end
end

Then(/^I should be on the New Account page$/) do
  on (OutputPageNew) do |page|
            page.h2.should include "Novi izlazni račun"
    end
end

Then(/^then I enter following data for Account$/) do |table|
  # table is a Cucumber::Ast::Table
  data=table.rows_hash
  on (OutputPageNew) do |page|
  	    page.partner=data['account name']
  	    page.desc=data['description']
  	    page.qty=data['quantity']
  	    page.price=data['price']
  	    page.final_discount=data['final discount']
  end
end

Then(/^I select Paid$/) do
  on (OutputPageNew) do |page|
  		page.paid
  end
end

Then(/^then I click Create Account$/) do 
  on (OutputPageNew) do |page|
  		page.create_account
  end
end

Then(/^new account should be added$/) do
  pending # express the regexp above with the code you wish you had
end
