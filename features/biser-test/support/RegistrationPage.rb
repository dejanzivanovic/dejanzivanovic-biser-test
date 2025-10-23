class RegistrationPage 
	include PageObject
  # biser-test.herokuapp.com/users/sign_in
  page_url "http://biser-test.herokuapp.com/users/sign_up"

  
  text_field(:user_email, :id=> 'user_email')
  text_field(:user_password, :id=> 'user_password')
  text_field(:confirm_password, :id=> 'user_password_confirmation')
  text_field(:company_name, :id=> 'user_company_name')
  text_field(:company_vat, :id=> 'user_oib')

  button(:registration, :value => "Registracija")
  link(:forgot_password, :text => "Zaboravili ste lozinku?")
end 