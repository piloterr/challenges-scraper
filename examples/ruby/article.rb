# Challenges Article API – Ruby example (stdlib only)
# Usage: PILOTERR_API_KEY=your-key ruby article.rb
require "json"
require "net/http"
require "uri"

uri = URI("https://api.piloterr.com/v2/challenges/article")
uri.query = URI.encode_www_form('query' => 'https://www.challenges.fr/entreprise/des-prix-inferieurs-de-90-a-95-en-chine-le-boom-des-diamants-de-synthese-secoue-lindustrie-mondiale-des-pierres-naturelles_647793')

request = Net::HTTP::Get.new(uri)
request["x-api-key"] = ENV.fetch("PILOTERR_API_KEY")

response = Net::HTTP.start(uri.host, uri.port, use_ssl: true, read_timeout: 120) do |http|
  http.request(request)
end

abort "Piloterr error #{response.code}: #{response.body}" unless response.is_a?(Net::HTTPSuccess)

puts JSON.pretty_generate(JSON.parse(response.body))
