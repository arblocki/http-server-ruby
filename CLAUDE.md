# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

This is a CodeCrafters challenge implementation for building an HTTP/1.1 server in Ruby. The server is designed to handle multiple clients and demonstrates understanding of TCP servers and HTTP request syntax.

## Running the Server

Run the HTTP server locally:
```sh
./your_program.sh
```

Or directly with:
```sh
bundle exec ruby app/main.rb
```

## Development Workflow

This project uses CodeCrafters' automated testing system. The typical workflow is:

1. Make changes to `app/main.rb`
2. Test locally using `./your_program.sh`
3. Submit to CodeCrafters for testing:
   ```sh
   git commit -am "your message"
   git push origin master
   ```

Test output from CodeCrafters will be streamed to your terminal after pushing.

## Architecture

**Entry Point**: `app/main.rb` - Contains the main TCP server implementation using Ruby's `Socket` library.

The HTTP server implementation should:
- Create a TCP server bound to localhost:4221
- Accept and handle multiple client connections
- Parse HTTP/1.1 requests
- Send properly formatted HTTP responses

## Configuration

- **Ruby Version**: 3.4 (specified in `codecrafters.yml`)
- **Dependencies**: Managed via Bundler (run `bundle install` when adding gems to `Gemfile`)
- **Debug Logging**: Can be enabled in `codecrafters.yml` by setting `debug: true`

## Important Notes

- Changes to `your_program.sh` only affect local runs, not CodeCrafters test execution
- The `.codecrafters/run.sh` file controls how the program runs on CodeCrafters servers
- Use print statements in `app/main.rb` for debugging - they appear in test output
