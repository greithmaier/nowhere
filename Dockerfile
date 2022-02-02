FROM ruby:3.0.0

RUN mkdir /app
WORKDIR /app
COPY Gemfile /app/Gemfile
COPY Gemfile.lock /app/Gemfile.lock
COPY . /app

# Latest Yarn for Webpacker
RUN curl -sS https://dl.yarnpkg.com/debian/pubkey.gpg | apt-key add -
RUN echo "deb https://dl.yarnpkg.com/debian/ stable main" | tee /etc/apt/sources.list.d/yarn.list

# Install Node, Postgres-Client, etc
RUN curl -sL https://deb.nodesource.com/setup_14.x | bash -
RUN apt-get update -qq && apt-get install -y nodejs postgresql-client cron
RUN apt-get install build-essential curl file git ruby-full locales --no-install-recommends -y && \
    rm -rf /var/lib/apt/lists/*
RUN apt-get update && apt-get install chromium -y
RUN npm install --global yarn

RUN bundle install
RUN whenever --update-crontab --set 'environment=development'

RUN yes n | rails webpacker:install

EXPOSE 3000
CMD ["rails", "server", "-b", "0.0.0.0"]
