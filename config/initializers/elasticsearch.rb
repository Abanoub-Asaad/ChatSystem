require 'elasticsearch'

ELASTICSEARCH_CLIENT = Elasticsearch::Client.new(
  host: ENV.fetch('ELASTICSEARCH_URL', 'http://127.0.0.1:9200'),
  log: Rails.env.development?,
  retry_on_failure: 5,
  request_timeout: 5,
  transport_options: {
    request: { timeout: 5 }
  }
)