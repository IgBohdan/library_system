# frozen_string_literal: true

require 'rails_helper'

RSpec.configure do |config|
  # Specify a root folder where Swagger JSON files are generated
  # NOTE: If you're using the rswag-api to serve Swagger files, you'll need to
  # ensure that it's configured to find the files at this location
  config.swagger_root = Rails.root.join('swagger').to_s

  # Define one or more Swagger documents and provide global metadata for each one
  # When you run the 'rswag:specs:swaggerize' rake task, the complete Swagger will
  # be generated at the provided path in json format. Just like in the show page of
  # the swagger-ui, you can specify different Swagger documents here. Or you
  # can expand the default one with more details to add to a already existing Rails application.
  # Basic setup with a general Swagger document.
  config.swagger_docs = {
    'v1/swagger.yaml' => {
      openapi: '3.0.1',
      info: {
        title: 'API V1',
        version: 'v1'
      },
      paths: {}
    }
  }

  # Specify the format of the output Swagger file when running 'rswag:specs:swaggerize'.
  # The default is to generate JSON; however, you can alternatively generate YAML
  # Set to true to enable YAML output
  config.swagger_format = :yaml
end

# Rswag::Api.configure do |c|
#   c.openapi_root = Rails.root.to_s + '/swagger'
# end
