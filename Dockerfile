FROM ruby:3.4.7-alpine

# Install dependencies
RUN apk add --no-cache \
    build-base \
    git \
    bash

# Set working directory
WORKDIR /app

# Copy Gemfile and Gemfile.lock
COPY Gemfile ./
COPY Gemfile.lock* ./

# Install gems
RUN bundle install

# Copy the rest of the application
COPY . .

# Default command
CMD ["bundle", "exec", "rspec"]

