# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Types
    # United States CASS Verified Address
    #
    # Address retrieved using CASS compliant address verification process
    class UsaCassVerifiedAddress < Model
      # Primary delivery address
      #
      # @return [String]
      def address1 = @hash["address1"]

      # Secondary address information
      #
      # @return [String]
      def address2 = @hash["address2"]

      # Additional secondary address information
      #
      # @return [String]
      def address3 = @hash["address3"]

      # Area code. Also known as Numbering Plan Area (NPA)
      # https://en.wikipedia.org/wiki/List_of_North_American_Numbering_Plan_area_codes
      #
      # @return [String]
      def area_code = @hash["area_code"]

      # Data required to perform a Carrier Route sort
      #
      # @return [String]
      def carrier_route = @hash["carrier_route"]

      # Character following the 5-digit or 9-digit ZIP Code. Part of the 11-digit barcode
      #
      # @return [String]
      def check_digit = @hash["check_digit"]

      # City name
      #
      # @return [String]
      def city = @hash["city"]

      # City Abbreviation. Empty string if not present
      #
      # @return [String]
      def city_abbreviation = @hash["city_abbreviation"]

      # Identifies the Congressional District. Empty string if not present
      #
      # @return [String]
      def congressional_district = @hash["congressional_district"]

      # ISO 3166 country code. Empty string if not present
      #
      # @return [String]
      def country_code = @hash["country_code"]

      # Name of the county
      #
      # @return [String]
      def county = @hash["county"]

      # Daylight saving time indicator
      #
      # @return [Boolean]
      def day_light_savings = @hash["day_light_savings"]

      # Last 2 digits of the primary street address number or Post Office box
      #
      # @return [String]
      def delivery_point = @hash["delivery_point"]

      # Delivery Point Validation (DPV) Confirmation code.
      #
      # @return [String]
      def dpv = @hash["dpv"]

      # Delivery Point Validation (DPV) CMRA code.
      #
      # @return [String]
      def dpv_cmra = @hash["dpv_cmra"]

      # Delivery Point Validation (DPV) Footnotes. Empty string if not present
      #
      # @return [String]
      def dpv_footnotes = @hash["dpv_footnotes"]

      # Delivery Point Validation (DPV) NoStat code.
      #
      # @return [String]
      def dpv_no_stat = @hash["dpv_no_stat"]

      # Delivery Point Validation (DPV) Vacant code.
      #
      # @return [String]
      def dpv_vacant = @hash["dpv_vacant"]

      # Enhanced Line of Travel. For arranging records in the order that a route is served by a
      # carrier. eLOT sequencing, when combined with Carrier Route codes, may allow Enhanced Carrier
      # Route (ECR) discounts to be claimed.
      #
      # @return [String]
      def elot = @hash["elot"]

      # Internal accounting number used by the USPS® when Post Offices or ZIP Codes are discontinued
      # and reassigned. The finance number reflects the geographic grouping of ZIP + 4 areas in
      # which these changes can be made.
      #
      # @return [String]
      def finance_number = @hash["finance_number"]

      # Federal Information Processing Standard code for a county. Empty string if not present
      #
      # @return [String]
      def fips_county_code = @hash["fips_county_code"]

      # Company name in a business address
      #
      # @return [String]
      def firm = @hash["firm"]

      # Letter codes returned by ZIP+4 encoding. Empty string if not present
      #
      # @return [String]
      def footnotes = @hash["footnotes"]

      # Indicates whether the address was geo-coded
      #
      # @return [Boolean]
      def geo_coded = @hash["geo_coded"]

      # Indicates whether a record may benefit from LACS processing.
      #
      # @return [String]
      def lacs_indicator = @hash["lacs_indicator"]

      # LACSLink Footnote. Return Code returned by the LACSLink process when an accurate address
      # match could not be made. These codes help identify the type of move and the type of
      # deficiency in the record which prevents a match. Possible values: - 'A' Address matched -
      # '00' No match - '09' The input record matched to a record in the master file, but the old
      # address is a highrise default - '14' The input record matched to a record in the master
      # file. The new address could not be converted to a deliverable address - '92' LACSLink
      # Record: Secondary Number Dropped from Input Address - The input record matched to a master
      # file record, but the input address had a secondary number and the master file record did
      # not. The record is a ZIP + 4 street level or high-rise match - '' Address not submitted to
      # LACSLink lookup
      #
      # @return [String]
      def lacs_link_footnote = @hash["lacs_link_footnote"]

      # LACSLink Indicator. Indicates whether the input address matched a record in the LACSLink
      # database.
      #
      # @return [String]
      def lacs_link_indicator = @hash["lacs_link_indicator"]

      # Latitude of the encoded address. Empty string if not present
      #
      # @return [String]
      def latitude = @hash["latitude"]

      # Longitude of the encoded address. Empty string if not present
      #
      # @return [String]
      def longitude = @hash["longitude"]

      # Information if a Private Mail Box (PMB) is found in an address. Empty string if not present
      #
      # @return [String]
      def parsed_pmb_designator = @hash["parsed_pmb_designator"]

      # Private Mail Box (PMB) number, if one is found in an address. Empty string if not present
      #
      # @return [String]
      def parsed_pmb_number = @hash["parsed_pmb_number"]

      # Notation following the street name indicating street direction. Empty string if not present
      #
      # @return [String]
      def parsed_post_directional = @hash["parsed_post_directional"]

      # Notation preceding the street name indicating street direction. Empty string if not present
      #
      # @return [String]
      def parsed_pre_directional = @hash["parsed_pre_directional"]

      # Number preceding the street name. Empty string if not present
      #
      # @return [String]
      def parsed_primary_number = @hash["parsed_primary_number"]

      # Street name. Empty string if not present
      #
      # @return [String]
      def parsed_street_name = @hash["parsed_street_name"]

      # Part of the delivery address line following the street name. Empty string if not present
      #
      # @return [String]
      def parsed_suffix = @hash["parsed_suffix"]

      # Identification of the secondary address unit. Empty string if not present
      #
      # @return [String]
      def parsed_unit_designator = @hash["parsed_unit_designator"]

      # Apartment or suite number. Empty string if not present
      #
      # @return [String]
      def parsed_unit_number = @hash["parsed_unit_number"]

      # Residential Delivery Indicator (RDI). Indicates whether USPS classifies the delivery point
      # as residential. Empty string if not present
      #
      # @return [String]
      def rdi = @hash["rdi"]

      # Type of address record.
      #
      # @return [String]
      def record_type = @hash["record_type"]

      # Standard two-letter state abbreviation
      #
      # @return [String]
      def state = @hash["state"]

      # Results of the SuiteLink lookup.
      #
      # @return [String]
      def suite_link_footnote = @hash["suite_link_footnote"]

      # Time zone. Empty string if not present
      #
      # @return [String]
      def time_zone = @hash["time_zone"]

      # Urban name required in the address of all mail being delivered to Puerto Rico. Empty string
      # if not present
      #
      # @return [String]
      def urbanization = @hash["urbanization"]

      # 5-digit ZIP Code and the four additional digits
      #
      # @return [String]
      def zip_code = @hash["zip_code"]
    end
  end
end
