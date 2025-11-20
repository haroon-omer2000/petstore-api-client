module PetstoreClient
  class Client
    attr_reader :configuration

    def initialize(config = nil)
      @configuration = config || PetstoreClient.configuration || Configuration.new
      @configuration.validate!
    end
  end
end

