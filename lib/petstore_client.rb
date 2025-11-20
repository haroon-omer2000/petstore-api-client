require 'faraday'
require 'json'

require_relative 'petstore_client/version'
require_relative 'petstore_client/configuration'
require_relative 'petstore_client/client'
require_relative 'petstore_client/errors/api_error'
require_relative 'petstore_client/errors/validation_error'
require_relative 'petstore_client/models/base'
require_relative 'petstore_client/models/category'
require_relative 'petstore_client/models/tag'
require_relative 'petstore_client/models/pet'
require_relative 'petstore_client/models/order'
require_relative 'petstore_client/endpoints/base'
require_relative 'petstore_client/endpoints/pet'
require_relative 'petstore_client/endpoints/store'

module PetstoreClient
  class << self
    attr_accessor :configuration
  end

  def self.configure
    self.configuration ||= Configuration.new
    yield(configuration)
  end

  def self.client
    @client ||= Client.new(configuration)
  end
end

