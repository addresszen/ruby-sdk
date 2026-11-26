# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Types
    # AutocompleteResponseResult
    class AutocompleteResult < Model
      # @return [Array<Types::AddressSuggestion>]
      def hits = read("hits") { |v| v.map { |item| Types::AddressSuggestion.from_hash(item) } }
    end
  end
end
