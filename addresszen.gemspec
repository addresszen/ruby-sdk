# frozen_string_literal: true

require_relative "lib/addresszen/version"

Gem::Specification.new do |spec|
  spec.name = "addresszen"
  spec.version = AddressZen::VERSION
  spec.authors = ["AddressZen"]
  spec.email = ["support@addresszen.com"]
  spec.summary = "Ruby client for the AddressZen API"
  spec.description = "US address verification, address autocomplete, email and phone " \
                     "validation and key management with the AddressZen API."
  spec.homepage = "https://docs.addresszen.com/docs/sdks/ruby"
  spec.license = "Nonstandard"
  spec.required_ruby_version = ">= 3.3"

  spec.metadata = {
    "homepage_uri" => spec.homepage,
    "source_code_uri" => "https://github.com/addresszen/ruby-sdk",
    "bug_tracker_uri" => "https://github.com/addresszen/feedback/issues",
    "rubygems_mfa_required" => "true"
  }

  # An allowlist: nothing else ships.
  spec.files = Dir["lib/**/*.rb", "sig/**/*.rbs"] +
               %w[LICENSE README.md CHANGELOG.md].select { |f| File.exist?(File.join(__dir__, f)) }
  spec.require_paths = ["lib"]
end
