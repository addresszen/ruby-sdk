# frozen_string_literal: true

# Generated from the OpenAPI spec. Do not edit.

module AddressZen
  # One method per API operation, named from its `operationId`. Client includes it.
  #
  # Path parameters are positional; query parameters and body properties are
  # keyword arguments. A keyword left nil is not sent.
  module Operations
    # Availability.
    #
    # Returns whether an API key can be used now, the search contexts it is licensed for and the
    # context that best matches the caller's IP address. The response reports these as `available`,
    # `contexts` and `context`.
    #
    # @param key [String] API Key
    # @return [Responses::ApiKeyResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/key-availability
    def key_availability(key)
      request(
        "GET",
        "/keys/{key}",
        :none,
        path: { "key" => key },
        response: Responses::ApiKeyResponse
      )
    end

    # Details.
    #
    # Returns private data on a key: remaining lookups, licensed datasets, usage limits,
    # notification settings and the search contexts the key can serve.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @return [Responses::ApiKeyDetailsResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/key-details
    def key_details(key)
      request(
        "GET",
        "/keys/{key}/details",
        :management_key,
        path: { "key" => key },
        response: Responses::ApiKeyDetailsResponse
      )
    end

    # Update Details.
    #
    # Updates a key's settings and returns its private details. Only the fields you send change. A
    # key on an unlimited plan ignores changes to `datasets`, `daily_limit` and `monthly_limit`.
    # Datasets set by your plan cannot be changed here: sending one with a different value returns a
    # 400.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] A name for the key
    # @param daily_limit [Hash]
    # @param monthly_limit [Hash]
    # @param individual_limit [Hash]
    # @param allowed_urls [Array<String>] A list of allowed URLs. An empty list disables the check.
    #   Up to 10 allowed.
    # @param redact_days [Integer] Number of days to preserve personal data stored in your key usage
    #   history. Set to 0 to prevent personal data storage
    # @param notifications [Hash]
    # @param ip_forwarding [Boolean] Accept IP addresses forwarded in the `AZ-Source-IP` header
    # @param datasets [Hash] Datasets you can switch on or off for this key. Datasets set by your
    #   plan (`paf`, `mr`, `nyb`, `ecad`, `ecaf`) cannot be changed here: sending one with a
    #   different value returns a 400.
    # @return [Responses::ApiKeyDetailsResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/update-key-details
    def update_key_details(
      key,
      name: nil,
      daily_limit: nil,
      monthly_limit: nil,
      individual_limit: nil,
      allowed_urls: nil,
      redact_days: nil,
      notifications: nil,
      ip_forwarding: nil,
      datasets: nil
    )
      request(
        "PUT",
        "/keys/{key}/details",
        :management_key,
        path: { "key" => key },
        body: {
          "name" => name,
          "daily_limit" => daily_limit,
          "monthly_limit" => monthly_limit,
          "individual_limit" => individual_limit,
          "allowed_urls" => allowed_urls,
          "redact_days" => redact_days,
          "notifications" => notifications,
          "ip_forwarding" => ip_forwarding,
          "datasets" => datasets
        },
        response: Responses::ApiKeyDetailsResponse
      )
    end

    # Usage Stats.
    #
    # Reports the number of lookups a key consumed over a date range, as a total and a daily
    # breakdown.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param start [Integer] Start Timestamp
    # @param end [Integer] End Timestamp
    # @param tags [String, Array<String>] Tags
    # @param licensee [String] Licensee Key
    # @return [Responses::ApiKeyUsageResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/key-usage
    def key_usage(key, start: nil, end: nil, tags: nil, licensee: nil)
      request(
        "GET",
        "/keys/{key}/usage",
        :management_key,
        path: { "key" => key },
        query: {
          "start" => start,
          "end" => binding.local_variable_get(:end),
          "tags" => tags,
          "licensee" => licensee
        },
        response: Responses::ApiKeyUsageResponse
      )
    end

    # Logs (CSV).
    #
    # Returns a CSV of the charged lookups made on a key, one row per request.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param start [Integer] Start Timestamp
    # @param end [Integer] End Timestamp
    # @param licensee [String] Licensee Key
    # @return [String]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/key-logs
    def key_logs(key, start: nil, end: nil, licensee: nil)
      request(
        "GET",
        "/keys/{key}/lookups",
        :management_key,
        path: { "key" => key },
        query: {
          "start" => start,
          "end" => binding.local_variable_get(:end),
          "licensee" => licensee
        }
      )
    end

    # Verify Address.
    #
    # Verifies an address against the USPS Coding Accuracy Support System (CASS) and returns it
    # standardized and corrected.
    #
    # @param query [String] Address input to verify.
    # @param tags [String, Array<String>] Tags
    # @param remove_firm [Boolean, String] Remove Firm
    # @param context [String] Identify the country of the address to verify. Defaults to United
    #   States (USA)
    # @param zip_code [String] Specify the ZIP code of an address. The following formats are
    #   accepted: `88310-5631`, `883105631`, `88310`.
    # @param city [String] City of an address.
    # @param state [String] State of an address. For the US, use the 2-letter state abbreviation.
    # @return [Responses::VerifyResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/address-verify
    def address_verify(
      query:,
      tags: nil,
      remove_firm: nil,
      context: nil,
      zip_code: nil,
      city: nil,
      state: nil
    )
      request(
        "POST",
        "/verify/addresses",
        :api_key,
        query: { "tags" => tags, "remove_firm" => remove_firm, "context" => context },
        body: { "query" => query, "zip_code" => zip_code, "city" => city, "state" => state },
        response: Responses::VerifyResponse
      )
    end

    # Find Address.
    #
    # Returns address suggestions for a partial address, ranked by relevance. Use it to autofill an
    # address form as the user types.
    #
    # @param query [String] Address Query
    # @param dataset [Array<String>] Filter by Dataset
    # @param context [String] Context
    # @param limit [Integer] Limit
    # @param bias_lonlat [String] Bias by Geolocation
    # @param bias_ip [Boolean, String] Bias by Geolocation of IP
    # @param box [String, Array<String>] Filter by Bounding Box
    # @param postal_code [String] Filter by postal code
    # @param postal_code_2 [String] Filter by postal code prefix
    # @param postal_code_3 [String] Filter by short postal code
    # @param city [String] Filter by city
    # @param state [String] Filter by state
    # @param state_code [String] Filter by state code
    # @param bias_postal_code [String] Bias by postal code
    # @param bias_postal_code_2 [String] Bias by postal code prefix
    # @param bias_postal_code_3 [String] Bias by short postal code
    # @param bias_city [String] Bias by city
    # @param bias_state [String] Bias by state
    # @param bias_state_code [String] Bias by state code
    # @param is_pobox [Boolean, String] Filter by PO Box
    # @param is_business [Boolean, String] Filter by business address
    # @return [Responses::AutocompleteResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/find-address
    def find_address(
      query: nil,
      dataset: nil,
      context: nil,
      limit: nil,
      bias_lonlat: nil,
      bias_ip: nil,
      box: nil,
      postal_code: nil,
      postal_code_2: nil,
      postal_code_3: nil,
      city: nil,
      state: nil,
      state_code: nil,
      bias_postal_code: nil,
      bias_postal_code_2: nil,
      bias_postal_code_3: nil,
      bias_city: nil,
      bias_state: nil,
      bias_state_code: nil,
      is_pobox: nil,
      is_business: nil
    )
      request(
        "GET",
        "/autocomplete/addresses",
        :api_key,
        query: {
          "query" => query,
          "dataset" => dataset,
          "context" => context,
          "limit" => limit,
          "bias_lonlat" => bias_lonlat,
          "bias_ip" => bias_ip,
          "box" => box,
          "postal_code" => postal_code,
          "postal_code_2" => postal_code_2,
          "postal_code_3" => postal_code_3,
          "city" => city,
          "state" => state,
          "state_code" => state_code,
          "bias_postal_code" => bias_postal_code,
          "bias_postal_code_2" => bias_postal_code_2,
          "bias_postal_code_3" => bias_postal_code_3,
          "bias_city" => bias_city,
          "bias_state" => bias_state,
          "bias_state_code" => bias_state_code,
          "is_pobox" => is_pobox,
          "is_business" => is_business
        },
        response: Responses::AutocompleteResponse
      )
    end

    # Retrieve Address.
    #
    # Returns the full address for an autocomplete suggestion id.
    #
    # @param address [String] ID of address suggestion
    # @param licensee [String] Licensee Key
    # @param filter [String, Array<String>] Restrict Result Fields
    # @param tags [String, Array<String>] Tags
    # @param remove_firm [Boolean, String] Remove Firm
    # @return [Responses::UsaResolveAddressResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/retrieve-address
    def retrieve_address(address, licensee: nil, filter: nil, tags: nil, remove_firm: nil)
      request(
        "GET",
        "/autocomplete/addresses/{address}/usa",
        :api_key,
        path: { "address" => address },
        query: {
          "licensee" => licensee,
          "filter" => filter,
          "tags" => tags,
          "remove_firm" => remove_firm
        },
        response: Responses::UsaResolveAddressResponse
      )
    end

    # Find Place.
    #
    # Returns place suggestions for a query, ranked by relevance. Places cover countries,
    # administrative areas at every level (such as states, counties and districts), capitals and
    # towns that are the seat of an administrative area. Other towns and villages are not covered,
    # nor are districts within a town or city: a county seat matches, a district inside it does not.
    # Historical places are excluded.
    #
    # @param query [String] Specifies the place to query. `q` is accepted as an alias.
    # @param country_iso [String, Array<String>] Filter by Country
    # @param bias_country_iso [String, Array<String>] Bias by country ISO code Boost addresses in
    #   the given country, as a 3-letter ISO 3166-1 code. Bias by multiple countries with a
    #   comma-separated list, e.g. `GBR,IRL`.
    # @param bias_lonlat [String] Bias by Geolocation
    # @param bias_ip [Boolean, String] Bias by Geolocation of IP
    # @return [Responses::PlaceResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/find-place
    def find_place(
      query: nil,
      country_iso: nil,
      bias_country_iso: nil,
      bias_lonlat: nil,
      bias_ip: nil
    )
      request(
        "GET",
        "/places",
        :api_key,
        query: {
          "query" => query,
          "country_iso" => country_iso,
          "bias_country_iso" => bias_country_iso,
          "bias_lonlat" => bias_lonlat,
          "bias_ip" => bias_ip
        },
        response: Responses::PlaceResponse
      )
    end

    # Resolve Place.
    #
    # Returns the full place for a place ID taken from a `/places` suggestion.
    #
    # @param place [String] ID of place suggestion
    # @param tags [String, Array<String>] Tags
    # @return [Responses::ResolvePlaceResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/resolve-place
    def resolve_place(place, tags: nil)
      request(
        "GET",
        "/places/{place}",
        :api_key,
        path: { "place" => place },
        query: { "tags" => tags },
        response: Responses::ResolvePlaceResponse
      )
    end

    # List.
    #
    # Returns a key's licensees, oldest first, up to 100 per request. The list omits canceled
    # licensees. The key must be enabled for sublicensing.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param starting_after [String] ID of the licensee after which to list results. Pass the `id`
    #   of the last licensee on the previous page.
    # @param limit [Integer] Limit
    # @param query [String] Filter results by licensee name. `q` is accepted as an alias.
    # @return [Responses::LicenseesResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/list-licensees
    def list_licensees(key, starting_after: nil, limit: nil, query: nil)
      request(
        "GET",
        "/keys/{key}/licensees",
        :management_key,
        path: { "key" => key },
        query: { "starting_after" => starting_after, "limit" => limit, "query" => query },
        response: Responses::LicenseesResponse
      )
    end

    # Create.
    #
    # Creates a licensee on a key and returns it with its generated `sl_` key. The key must be
    # enabled for sublicensing.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] Licensee individual or company name
    # @param address [String] Licensee's first, second and third line address as well as post town
    #   concatenated by commas
    # @param postcode [String] Licensee's postcode
    # @param whitelist [Array<String>] A list of allowed URLs. An empty list disables the check.
    # @param daily [Hash]
    # @return [Responses::LicenseeResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/create-licensee
    def create_licensee(key, name: nil, address: nil, postcode: nil, whitelist: nil, daily: nil)
      request(
        "POST",
        "/keys/{key}/licensees",
        :management_key,
        path: { "key" => key },
        body: {
          "name" => name,
          "address" => address,
          "postcode" => postcode,
          "whitelist" => whitelist,
          "daily" => daily
        },
        response: Responses::LicenseeResponse
      )
    end

    # Retrieve.
    #
    # Returns a licensee by its `sl_` key. A canceled or unknown licensee returns `404`.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::LicenseeResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/retrieve-licensee
    def retrieve_licensee(key, licensee)
      request(
        "GET",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::LicenseeResponse
      )
    end

    # Cancel.
    #
    # Cancels a licensee. Its key stops working and it drops out of the licensee list. Contact us to
    # reverse it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::DeleteLicenseeResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/delete-licensee
    def delete_licensee(key, licensee)
      request(
        "DELETE",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::DeleteLicenseeResponse
      )
    end

    # Update.
    #
    # Updates a licensee's address, ZIP or postal code, allowed URLs and daily limit. Returns the
    # updated licensee. The name is fixed at creation.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @param address [String] Licensee's first, second and third line address as well as post town
    #   concatenated by commas
    # @param postcode [String] Licensee's postcode
    # @param whitelist [Array<String>] A list of allowed URLs. An empty list disables the check.
    # @param daily [Hash]
    # @return [Responses::LicenseeResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/update-licensee
    def update_licensee(key, licensee, address: nil, postcode: nil, whitelist: nil, daily: nil)
      request(
        "POST",
        "/keys/{key}/licensees/{licensee}",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        body: {
          "address" => address,
          "postcode" => postcode,
          "whitelist" => whitelist,
          "daily" => daily
        },
        response: Responses::LicenseeResponse
      )
    end

    # Regenerate Key.
    #
    # Regenerates a licensee's key and returns the licensee with the new key. The previous key stops
    # working immediately, so update any integration that uses it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param licensee [String] Licensee Key
    # @return [Responses::LicenseeResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/regenerate-licensee-key
    def regenerate_licensee_key(key, licensee)
      request(
        "POST",
        "/keys/{key}/licensees/{licensee}/regenerate-key",
        :management_key,
        path: { "key" => key, "licensee" => licensee },
        response: Responses::LicenseeResponse
      )
    end

    # List.
    #
    # Returns every configuration stored against a key, oldest first.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @return [Responses::ConfigsResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/list-configs
    def list_configs(key)
      request(
        "GET",
        "/keys/{key}/configs",
        :management_key,
        path: { "key" => key },
        response: Responses::ConfigsResponse
      )
    end

    # Create.
    #
    # Creates a named configuration on a key and returns it.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param name [String] A unique name to identify the configuration payload
    # @param payload [String] A serialized payload of up to `65536` characters
    # @return [Responses::ConfigResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/create-config
    def create_config(key, name:, payload:)
      request(
        "POST",
        "/keys/{key}/configs",
        :management_key,
        path: { "key" => key },
        body: { "name" => name, "payload" => payload },
        response: Responses::ConfigResponse
      )
    end

    # Retrieve.
    #
    # Returns a configuration by name. This request needs no Management Key, so a browser
    # integration can read its own configuration at runtime.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @return [Responses::ConfigResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/retrieve-config
    def retrieve_config(key, config)
      request(
        "GET",
        "/keys/{key}/configs/{config}",
        :none,
        path: { "key" => key, "config" => config },
        response: Responses::ConfigResponse
      )
    end

    # Delete.
    #
    # Permanently deletes a configuration object.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @return [Responses::DeleteConfigResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/delete-config
    def delete_config(key, config)
      request(
        "DELETE",
        "/keys/{key}/configs/{config}",
        :management_key,
        path: { "key" => key, "config" => config },
        response: Responses::DeleteConfigResponse
      )
    end

    # Update.
    #
    # Replaces a configuration's payload and returns the updated configuration. The name is fixed at
    # creation.
    #
    # Needs the Management Key.
    #
    # @param key [String] API Key
    # @param config [String] Configuration Name
    # @param payload [String] A serialized payload of up to `65536` characters
    # @return [Responses::ConfigResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/update-config
    def update_config(key, config, payload: nil)
      request(
        "POST",
        "/keys/{key}/configs/{config}",
        :management_key,
        path: { "key" => key, "config" => config },
        body: { "payload" => payload },
        response: Responses::ConfigResponse
      )
    end

    # Email Validation.
    #
    # Validates an email address and reports whether it is deliverable.
    #
    # @param query [String] Specifies the email address to validate
    # @param tags [String, Array<String>] Tags
    # @return [Responses::EmailResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/email-validation
    def email_validation(query:, tags: nil)
      request(
        "GET",
        "/emails",
        :api_key,
        query: { "query" => query, "tags" => tags },
        response: Responses::EmailResponse
      )
    end

    # Phone Number Validation.
    #
    # Validates a phone number and returns its country, its national and international formats and
    # the network it was originally assigned to.
    #
    # @param query [String] Specifies the phone number to validate. Phone number must include a
    #   country code in an acceptable format. For instance, US phone numbers should be prefixed with
    #   `+1`, `1` or `001`.
    # @param current_carrier [Boolean, String] When set to `true`, the API retrieves and populates
    #   the current network of the phone number.
    # @param tags [String, Array<String>] Tags
    # @return [Responses::PhoneNumberResponse]
    # @see https://docs.addresszen.com/docs/sdks/ruby/endpoints/phone-number-validation
    def phone_number_validation(query:, current_carrier: nil, tags: nil)
      request(
        "GET",
        "/phone_numbers",
        :api_key,
        query: { "query" => query, "current_carrier" => current_carrier, "tags" => tags },
        response: Responses::PhoneNumberResponse
      )
    end
  end
end
