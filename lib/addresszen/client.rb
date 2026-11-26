# frozen_string_literal: true

module AddressZen
  # The AddressZen API client: one method per operation (Operations).
  #
  # @example
  #   client = AddressZen::Client.new(api_key: "ak_test")
  #   client.find_address(query: "1010 Cauthen Ln").result.hits.first.suggestion
  class Client < BaseClient
    include Operations
  end
end
