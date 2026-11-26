# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Responses
    # Address Verify Response
    class VerifyResponse < Model
      # @return [Integer]
      def code = @hash["code"]

      # @return [String]
      def message = @hash["message"]

      # @return [Types::UsaVerifyMatch, Types::UsaVerifyNoMatch]
      def result = read("result") { |v| hydrate_result(v) }

      private

      def hydrate_result(value)
        Union.hydrate(
          value,
          [
            [Types::UsaVerifyNoMatch, { "match" => [nil] }, []]
          ],
          Types::UsaVerifyMatch
        )
      end
    end
  end
end
