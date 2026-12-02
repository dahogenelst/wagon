# Wagon

[![CI](https://github.com/dahogenelst/wagon/actions/workflows/ci.yml/badge.svg)](https://github.com/dahogenelst/wagon/actions/workflows/ci.yml)

> **Modernized fork** of [locomotivecms/wagon](https://github.com/locomotivecms/wagon), one of the LocomotiveCMS gems
> kept up to date under [dahogenelst](https://github.com/dahogenelst): Ruby 3.3+ (tested on 3.3 and 4.0), Steam 2
> (Liquid 5, haml 7), Puma 8. Works with the modernized [Engine](https://github.com/dahogenelst/engine) 5.
> **Alpha** (4.0.0.alpha1): in development, not used in production yet. Not published on rubygems.org: use it from GitHub.

Wagon is a command line tool that let's you develop for Locomotive right on your local machine.

With Wagon, you can generate the scaffolding for a new Locomotive site and start adding the content types and templates you need using any text editor. And thanks to Wagon's built-in web server, you can preview the site with your computer's web browser.

Wagon can also deploy sites to any Locomotive Engine using the wagon deploy command. Your changes will immediately be reflected on that site without restarting or making any changes to the Engine server app.

Wagon renders `.liquid` and `.liquid.haml` templates, and leaves the assets to the tools of your choice (webpack, vite...). It also works well with source version control systems like git.

## Installation

Wagon runs from a Gemfile (it is not published on rubygems.org), pinned to the tags of one release:

```ruby
source 'https://rubygems.org'

gem 'locomotivecms_wagon',  github: 'dahogenelst/wagon',  tag: 'v4.0.0.alpha1'
gem 'locomotivecms_steam',  github: 'dahogenelst/steam',  tag: 'v2.0.0.alpha1'
gem 'locomotivecms_coal',   github: 'dahogenelst/coal',   tag: 'v2.0.0.alpha1'
gem 'locomotivecms_common', github: 'dahogenelst/common', tag: 'v1.0.0.alpha1'
```

Use `branch: 'master'` on all four to follow the development versions instead.

    $ bundle install
    $ bundle exec wagon init my_site
    $ cd my_site && bundle install && bundle exec wagon serve

A new site gets the same Gemfile, pinned to the release of the Wagon that generated it. `wagon auth`, `wagon deploy`, `wagon sync` and `wagon backup` work with an Engine 5.

**Tip (macOS):** a `.local` host name (`locomotive.local`) costs 5 seconds per request (Bonjour is asked first).
Deploy to `http://127.0.0.1:3000`, or use a host name that does not end in `.local`.

## Documentation

Please, visit the documentation website of Locomotive.

  [https://doc.locomotivecms.com](https://doc.locomotivecms.com)

## Developers / Contributors

### Get the development version of the Steam gem

    $ git clone https://github.com/dahogenelst/steam.git

  Note: If you want to contribute, you may consider to fork it instead

### Get the source of Wagon

    $ git clone https://github.com/dahogenelst/wagon.git
    $ cd wagon

  Note: Again, if you want to contribute, you may consider to fork it instead

  To use your local Steam: `bundle config set --local local.locomotivecms_steam ../steam`.

    $ bundle install

### Test it

#### Run the spec tests

    $ bundle exec rake spec

#### Run the server with a default site

    $ bundle exec bin/wagon serve spec/fixtures/default

## Contributing

1. Fork it
2. Create your feature branch (`git checkout -b my-new-feature`)
3. Commit your changes (`git commit -am 'Add some feature'`)
4. Push to the branch (`git push origin my-new-feature`)
5. Create new Pull Request

## Contact

Feel free to contact me (didier at nocoffee dot fr).

Copyright (c) 2020 NoCoffee, released under the MIT license
