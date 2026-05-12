Pod::Spec.new do |s|
  s.name         = "BookStoreNetworking"
  s.version      = "1.0.0"
  s.summary      = "Networking module for BookStoreApp"
  s.description  = "Encapsulates all API logic for the bookstore technical test."
  s.homepage     = "https://github.com/ragotrebor"
  s.license      = { :type => "MIT", :file => "LICENSE" }
  s.author       = { "Roberto García" => "garciamercado.r@gmai.com" }
  s.platform     = :ios, "15.0"
  s.source       = { :path => "." }

  # El punto clave: le decimos a CocoaPods que use el binario
  s.vendored_frameworks = "BookStoreNetworking.xcframework"
  
  s.swift_version = "6.0"
end