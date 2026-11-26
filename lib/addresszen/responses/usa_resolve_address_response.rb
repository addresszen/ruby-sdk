# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Responses
    # Address Retrieve Response
    class UsaResolveAddressResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # A single address.
      #
      # @return [Types::Address]
      def result = read("result") { |v| Types::Address.from_hash(v) }
    end
  end
end
