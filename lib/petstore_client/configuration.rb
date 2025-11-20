module PetstoreClient
  class Configuration
    attr_accessor :api_key, :base_url, :timeout

    def initialize
      @api_key = ENV['PETSTORE_API_KEY'] || 'special-key'
      @base_url = ENV['PETSTORE_BASE_URL'] || 'https://petstore.swagger.io/v2'
      @timeout = 30
    end

    def validate!
      raise ConfigurationError, 'API key is required' if api_key.nil? || api_key.empty?
      raise ConfigurationError, 'Base URL is required' if base_url.nil? || base_url.empty?
    end
  end

  class ConfigurationError < StandardError; end
end

