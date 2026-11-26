# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Types
    # No Address Match
    class UsaVerifyNoMatch < Model
      # Originally submitted query
      #
      # @return [String]
      def query = @hash["query"]

      # Originally submitted city
      #
      # @return [String]
      def query_city = @hash["query_city"]

      # Originally submitted state
      #
      # @return [String]
      def query_state = @hash["query_state"]

      # Originally submitted zip_code
      #
      # @return [String]
      def query_zip_code = @hash["query_zip_code"]

      # Nearest matching address
      #
      # @return [Hash{String => Object}, nil]
      def match = @hash["match"]

      # @return [Integer]
      def count = @hash["count"]

      # @return [Integer]
      def fit = @hash["fit"]

      # @return [Integer]
      def confidence = @hash["confidence"]

      # Why the address could not be verified, for people to read. For example `Address not found`,
      # `House number not valid for this street`, `Invalid city, state or ZIP code` or `Address
      # could not be parsed`.
      #
      # @return [String]
      def match_information = @hash["match_information"]

      # Empty if no match
      #
      # @return [String]
      def address_line_one = @hash["address_line_one"]

      # Empty if no match
      #
      # @return [String]
      def address_line_two = @hash["address_line_two"]

      # Empty if no match
      #
      # @return [String]
      def city = @hash["city"]

      # Empty if no match
      #
      # @return [String]
      def state = @hash["state"]

      # Empty if no match
      #
      # @return [String]
      def zip_code = @hash["zip_code"]

      # Empty if no match
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]
    end
  end
end
