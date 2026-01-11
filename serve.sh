#!/bin/bash
# Script to serve Jekyll site with correct Ruby version

export PATH="/opt/homebrew/opt/ruby/bin:$PATH"
export PATH="/opt/homebrew/lib/ruby/gems/4.0.0/bin:$PATH"

bundle exec jekyll serve
