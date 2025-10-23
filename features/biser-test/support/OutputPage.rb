class OutputPage 
	include PageObject
  # biser-test.herokuapp.com/users/sign_in
  page_url "http://http://biser-test.herokuapp.com/output_invoices"

  h2(:h2, :xpath => '//div[2]/div[2]/div/div/form/h2')
  link(:new_account, :text => "Novi račun")
  
end 

class OutputPageNew
  include PageObject

  page_url "http://biser-test.herokuapp.com/output_invoices/new"

  h2(:h2, :class => 'wrapper')
  text_field(:partner, :name => "partner_name")
  text_field(:desc, :class=> "item_description")
  text_field(:qty, :name=> 'output_invoice[items][][quantity]')
  text_field(:price, :name=> 'output_invoice[items][][price]')
  text_field(:final_discount, :name => "output_invoice[bonus_discount_with_precision]")
  checkbox(:paid, :name => 'output_invoice[paid]')
  button(:create_account, :value => "Kreiraj izlazni račun")
  


 end 