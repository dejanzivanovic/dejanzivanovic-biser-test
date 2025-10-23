$LOAD_PATH.unshift(File.join(File.dirname(__FILE__), '../../', 'lib'))

require 'rspec/expectations'
require 'watir-webdriver'
require 'selenium-webdriver'
require 'page-object'

World(PageObject::PageFactory)
Before do 
	@browser=Selenium::WebDriver.for :firefox	
end

After do
	@browser.close
end
