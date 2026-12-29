# Gemfather CLI

![Build status](https://github.com/k0va1/gemfather-cli/actions/workflows/main.yml/badge.svg)

`gemfather-cli` allows you to create new gems easily providing predifined templates

[![asciicast](https://asciinema.org/a/598640.svg)](https://asciinema.org/a/598640)

It includes:
* Makefile
* Linter config
* Test config
* Zeitwerk autoloading for the generated gem

## Supported Ruby versions

This gem supports Ruby version >= 2.6.0

## Installation

`gem install gemfather-cli`

## Usage

Just call `gemfather` in the terminal

For example, in a generated gem named `my_gem`, define `MyGem::Report` in
`lib/my_gem/report.rb`. After `require "my_gem"`, Zeitwerk loads that file
the first time you reference `MyGem::Report`.

## Development

* run `make install` to install gem dependencies
* run `make start` to install gem dependencies
* run `make test` to run tests
* run `make lint-fix` to run autocorrect
* run `make install_gem` to intall gem locally
* run `make reinstall_gem` to reintall gem locally

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/k0va1/gemfather-cli.

## License

The gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).
