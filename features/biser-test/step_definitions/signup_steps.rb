Given(/^I go to SignIn Page$/) do
  visit SignInPage
end

Given(/^I enter password email and password for user Dejan Zivanovic$/) do
  on (SignInPage) do |page|
  					page.user_email='dejan.zivanovic@live.com'
  					page.user_password='q1w2e3r4'
  	end
end

Then(/^I click Prijava$/) do
  on (SignInPage) do |page|
  					page.commit
  	end
end


Then(/^I should be loged in$/) do
  pending # express the regexp above with the code you wish you had
end

