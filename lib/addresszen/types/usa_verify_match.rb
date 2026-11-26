# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Types
    # Address Match
    class UsaVerifyMatch < Model
      # Submitted query
      #
      # @return [String]
      def query = @hash["query"]

      # Submitted city
      #
      # @return [String]
      def query_city = @hash["query_city"]

      # Submitted state
      #
      # @return [String]
      def query_state = @hash["query_state"]

      # Submitted zip_code
      #
      # @return [String]
      def query_zip_code = @hash["query_zip_code"]

      # Nearest matching address. A CASS verified address in the United States. Elsewhere, the
      # address in the same format Retrieve Address returns, with the raw dataset record in `native`
      #
      # @return [Types::UsaCassVerifiedAddress, Types::Address]
      def match = read("match") { |v| hydrate_match(v) }

      # The number of addresses we matched to the input. We return the closest match by default.
      #
      # @return [Integer]
      def count = @hash["count"]

      # A score represented as a number between 1 and 0. Fit compares the address elements present
      # in your query against the matching address elements. It does not incorporate elements you
      # have not presented in the score. A partial address (e.g. 123 Main St) will have a fit of 1
      # even though it is missing city and zip code. Its confidence score will be less than 1
      # however because it is missing some crucial elements.
      #
      # @return [Float]
      def fit = @hash["fit"]

      # A confidence score represented as a number between 1 and 0. 1 indicates a full match. 0
      # indicates no complete matching elements.
      #
      # @return [Float]
      def confidence = @hash["confidence"]

      # Additional information about the match.
      #
      # @return [String]
      def match_information = @hash["match_information"]

      # Primary delivery address
      #
      # @return [String]
      def address_line_one = @hash["address_line_one"]

      # Secondary address information
      #
      # @return [String]
      def address_line_two = @hash["address_line_two"]

      # City name
      #
      # @return [String]
      def city = @hash["city"]

      # State name
      #
      # @return [String]
      def state = @hash["state"]

      # ZIP code
      #
      # @return [String]
      def zip_code = @hash["zip_code"]

      # 2-letter ISO country code
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      private

      def hydrate_match(value)
        Union.hydrate(
          value,
          [
            [
              Types::UsaCassVerifiedAddress,
              {},
              %w[
                address1 address2 address3 area_code carrier_route check_digit city
                city_abbreviation congressional_district country_code county day_light_savings
                delivery_point dpv dpv_cmra dpv_footnotes dpv_no_stat dpv_vacant elot finance_number
                fips_county_code firm footnotes geo_coded lacs_indicator lacs_link_footnote
                lacs_link_indicator latitude longitude parsed_pmb_designator parsed_pmb_number
                parsed_post_directional parsed_pre_directional parsed_primary_number
                parsed_street_name parsed_suffix parsed_unit_designator parsed_unit_number rdi
                record_type state suite_link_footnote time_zone urbanization zip_code
              ]
            ]
          ],
          Types::Address
        )
      end
    end
  end
end
