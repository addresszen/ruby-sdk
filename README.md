<img src="https://docs.addresszen.com/img/sdks/ruby.svg" alt="" width="72">

# AddressZen Ruby SDK

Calls to the AddressZen API from Ruby 3.3 or later, with no runtime dependencies.

```bash
gem install addresszen
```

```ruby
require "addresszen"

client = AddressZen::Client.new(api_key: "ak_test")

response = client.address_verify(query: "1010 Cauthen Ln, Alamogordo, NM 88310")
result = response.result
if result.is_a?(AddressZen::Types::UsaVerifyMatch)
  puts "#{result.address_line_one}, #{result.city}, #{result.state} #{result.zip_code}"
else
  puts "No match"
end

response = client.find_address(query: "1010 Cauthen Ln")
response.result.hits.each { |hit| puts hit.suggestion }
```

Each API operation is one method on the client, named from its operation ID, such as `address_verify`, `find_address` or `key_usage`. Path parameters are positional and everything else is a keyword argument. Every response is an object with one reader per field under the API's own name, `[]` for any key and `to_h` for the decoded body, unknown fields included. An HTTP error raises `AddressZen::ApiError`, with the HTTP status in `status` and the API error code in `code`.

Key, licensee and configuration operations need your Management Key: pass `management_key:` to `Client.new`. Keep it on your server.

[Documentation](https://docs.addresszen.com/docs/sdks/ruby) covers setup, address verification, autocomplete, email and phone validation, keys, licensees, responses, errors and a reference page for every operation. Coding agents can install the `azn-ruby-sdk` skill with `npx skills add addresszen/skills`.

## License

SEE LICENSE IN LICENSE
