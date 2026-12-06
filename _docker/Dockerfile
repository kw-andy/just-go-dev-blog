# Build du blog Jekyll : Ruby 3.0, comme sur l ancien serveur (16.04, .rvm ruby-3.0.0).
FROM ruby:3.0
WORKDIR /gems
COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs 4
WORKDIR /site
ENV JEKYLL_ENV=production HOME=/tmp
