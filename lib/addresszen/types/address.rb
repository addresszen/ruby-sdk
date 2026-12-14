# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  module Types
    # Address
    #
    # A single address.
    #
    # Every address is returned in this shape, whatever dataset it came from. US and non-US
    # addresses share the same fields, so an integration reads one format only.
    #
    # - `dataset` identifies where the address came from. Fields a dataset does not carry are
    #   returned as an empty string (`""`)
    # - `native` carries the raw dataset record, exactly as the dataset supplies it. Retrieve
    #   Address returns it for every dataset except `usps`, whose address already is the USPS record
    class Address < Model
      # Globally unique internally generated identifier for an address
      #
      # @return [String]
      def id = @hash["id"]

      # Indicates the provenance of an address.
      #
      # @return [String]
      def dataset = @hash["dataset"]

      # 3-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso = @hash["country_iso"]

      # 2-letter country code (ISO 3166-1)
      #
      # @return [String]
      def country_iso_2 = @hash["country_iso_2"]

      # Full country names (ISO 3166)
      #
      # @return [String]
      def country = @hash["country"]

      # Language represented by 2-letter ISO Code (639-1)
      #
      # @return [String]
      def language = @hash["language"]

      # Building, house, rural route, contract box or PO Box number. The numeric or alphanumeric
      # component of an address preceding the street name.
      #
      # @return [String]
      def primary_number = @hash["primary_number"]

      # Number of the subunit, apartment, suite etc.
      #
      # @return [String]
      def secondary_number = @hash["secondary_number"]

      # 4-digit ZIP add-on code. USPS addresses only.
      #
      # @return [String]
      def plus_4_code = @hash["plus_4_code"]

      # The primary delivery line (usually the street address) of the address.
      #
      # @return [String]
      def line_1 = @hash["line_1"]

      # Secondary delivery line of the address. Typically populated if the first line is the firm or
      # building name.
      #
      # @return [String]
      def line_2 = @hash["line_2"]

      # Final line of the address, comprising city, state or region and postal code.
      #
      # @return [String]
      def last_line = @hash["last_line"]

      # Postal code identifying the delivery area. For US addresses this is the 5-digit ZIP Code.
      # Outside the USA, the full postal code.
      #
      # @return [String]
      def zip_code = @hash["zip_code"]

      # Nine-digit code that identifies a small geographic delivery area serviceable by a single
      # carrier; appears in the last line of the address on a mail piece. Outside the USA, the full
      # postal code, the same as `zip_code`.
      #
      # @return [String]
      def zip_plus_4_code = @hash["zip_plus_4_code"]

      # Key that uniquely identifies the source dataset record. For USPS this is the Update Key
      # Number: a database segment code (V1, V2, W1, W2, X1, X2, Y1, Y2, Z1 or Z2) followed by eight
      # alphanumeric characters. It is fixed for the life of the record and is not used in address
      # matching.
      #
      # @return [String]
      def update_key_number = @hash["update_key_number"]

      # An alphabetic value identifying the type of USPS record backing the address.
      #
      # @return [String]
      def record_type_code = @hash["record_type_code"]

      # A 4-character ID identifying the USPS postal route for the address. The first character
      # indicates the route type:
      #
      # @return [String]
      def carrier_route_id = @hash["carrier_route_id"]

      # A geographic direction that precedes the street name.
      #
      # @return [String]
      def street_pre_directional_abbreviation = @hash["street_pre_directional_abbreviation"]

      # The official name of the street as assigned by the local governing authority. Contains the
      # street name only, without directionals (EAST, WEST, etc.) or suffixes (ST, DR, BLVD, etc.).
      # May also contain literals such as PO BOX, GENERAL DELIVERY, USS, PSC or UNIT.
      #
      # @return [String]
      def street_name = @hash["street_name"]

      # Standard abbreviation for the trailing designator in a street address.
      #
      # @return [String]
      def street_suffix_abbreviation = @hash["street_suffix_abbreviation"]

      # A geographic direction that follows the street name.
      #
      # @return [String]
      def street_post_directional_abbreviation = @hash["street_post_directional_abbreviation"]

      # The name of a company, building, apartment complex, shopping center or other distinguishing
      # secondary address information.
      #
      # @return [String]
      def building_or_firm_name = @hash["building_or_firm_name"]

      # A descriptive code identifying the type of secondary range held in the secondary number
      # field, e.g. apartment, suite or trailer.
      #
      # @return [String]
      def address_secondary_abbreviation = @hash["address_secondary_abbreviation"]

      # Code specifying whether the backing USPS record is a base (preferred) or alternate record.
      #
      # @return [String]
      def base_alternate_code = @hash["base_alternate_code"]

      # The Locatable Address Conversion Service (LACS) indicator marks USPS records converted to
      # the LACS system, which lets mailers convert a rural route address to a city-style address so
      # emergency services can locate it.
      #
      # @return [String]
      def lacs_status_indicator = @hash["lacs_status_indicator"]

      # An alphabetic value identifying the type of government agency at the delivery point and/or
      # whether a firm is the only delivery at an address.
      #
      # @return [String]
      def government_building_indicator = @hash["government_building_indicator"]

      # Abbreviated name of the state, province or region. For US addresses this is the 2-character
      # state, territory or armed forces designation ("AA", "AE" or "AP" for APO/FPO/DPO).
      #
      # @return [String]
      def state_abbreviation = @hash["state_abbreviation"]

      # Full name of the state, province or region.
      #
      # @return [String]
      def state = @hash["state"]

      # Municipality City State Key. Currently blank.
      #
      # @return [String]
      def municipality_city_state_key = @hash["municipality_city_state_key"]

      # An index to the USPS City State file that provides the urbanization name for this delivery
      # range.
      #
      # @return [String]
      def urbanization_city_state_key = @hash["urbanization_city_state_key"]

      # An index to the USPS City State product record that provides the preferred last-line name
      # for this address range.
      #
      # @return [String]
      def preferred_last_line_city_state_key = @hash["preferred_last_line_city_state_key"]

      # Name of the county, parish or equivalent administrative area. Blank for APO/FPO/DPO
      # addresses.
      #
      # @return [String]
      def county = @hash["county"]

      # City or town name used for mailing; appears in the last line of the address.
      #
      # @return [String]
      def city = @hash["city"]

      # A standard 13-character abbreviation for a city/state name. Only used for names longer than
      # 13 characters with a city state mailing name indicator of "Y"; blank otherwise.
      #
      # @return [String]
      def city_abbreviation = @hash["city_abbreviation"]

      # The default preferred or alternate preferred last-line name for a ZIP Code.
      #
      # @return [String]
      def preferred_city = @hash["preferred_city"]

      # The type of locale identified in the city/state name. The facility may be a USPS facility,
      # such as a post office, station or branch, or a non-postal place name.
      #
      # @return [String]
      def city_state_name_facility_code = @hash["city_state_name_facility_code"]

      # Describes the type of ZIP area a 5-digit ZIP Code serves, e.g. a single educational
      # institution, post office boxes only or a single address with unusually high mail volume.
      #
      # @return [String]
      def zip_classification_code = @hash["zip_classification_code"]

      # Specifies whether the city state name can be used as the last line of an address on a mail
      # piece.
      #
      # @return [String]
      def city_state_mailing_name_indicator = @hash["city_state_mailing_name_indicator"]

      # Identifies where automation Carrier Route rates are available and where the commingling of
      # automation and non-automation mail, including Enhanced Carrier Routes and 5-digit presort,
      # on the same pallet or in the same container is allowed.
      #
      # @return [String]
      def carrier_route_rate_sortation = @hash["carrier_route_rate_sortation"]

      # A code assigned to USPS facilities (primarily Post Offices) to collect cost and statistical
      # data and compile revenue and expense data. Returned as an integer, so leading zeros are
      # dropped: pad to 6 digits to recover the code. An empty string if not available.
      #
      # @return [String, Integer]
      def finance_number = @hash["finance_number"]

      # A standard value identifying a geographic area within the United States served by a member
      # of the U.S. House of Representatives, returned as an integer, e.g. `12`. An empty string for
      # APO/FPO/DPO addresses and for states with a single at-large member.
      #
      # @return [String, Integer]
      def congressional_district_number = @hash["congressional_district_number"]

      # The 3-digit Federal Information Processing Standard (FIPS) code of the county or parish
      # within its state. In Alaska it identifies a region within the state. Returned as an integer,
      # so leading zeros are dropped: `61` is FIPS code `061`. Pad to 3 digits to recover the code.
      # An empty string for APO/FPO/DPO addresses whose record type is "S", "H" or "F".
      #
      # @return [String, Integer]
      def county_number = @hash["county_number"]

      # The raw dataset record backing an address, exactly as the dataset supplies it. One schema
      # per dataset; `dataset` on the record says which.
      #
      # @return [Model, Hash{String => Object}, nil] A {Types::NativeRecord} variant.
      def native = read("native") { |v| Types::NativeRecord.from_hash(v) }
    end
  end
end
