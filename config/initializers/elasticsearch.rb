require 'elasticsearch'

Elasticsearch::Client.new(
  host: 'localhost:9200',
  log: Rails.env.development?
)

ELASTICSEARCH_CLIENT = Elasticsearch::Client.new(
  host: 'localhost:9200'
)