#!/usr/bin/env ruby
# frozen_string_literal: true

require "digest"
require "tempfile"

EMPTY_SHA = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855"
REPO_ROOT = File.expand_path("..", __dir__)

casks = Dir.glob(File.join(REPO_ROOT, "Casks", "*.rb")).sort
abort "No cask files found under #{REPO_ROOT}/Casks" if casks.empty?

casks.each do |f|
  rel = f.delete_prefix("#{REPO_ROOT}/")
  abort "Ruby syntax check failed for #{rel}" unless system("ruby", "-c", f)

  txt = File.read(f)
  ver = txt[/version\s+"([^"]+)"/, 1] or abort "Missing version in #{rel}"
  sha = txt[/sha256\s+"([0-9a-f]{64})"/, 1] or abort "Missing sha256 in #{rel}"
  url = txt[/url\s+"([^"]+)"/, 1] or abort "Missing url in #{rel}"
  url = url.gsub("\#{version}", ver)

  abort "Empty-file sha256 in #{rel}" if sha == EMPTY_SHA

  Tempfile.create(["cask-", ".bin"]) do |tmp|
    tmp.close
    ok = system(
      "curl", "-fsSL",
      "--connect-timeout", "15",
      "--max-time", "60",
      "--retry", "3",
      url, "-o", tmp.path
    )
    abort "Download failed for #{rel}: #{url}" unless ok
    size = File.size(tmp.path)
    abort "Downloaded empty file for #{rel}: #{url}" if size == 0
    actual = Digest::SHA256.file(tmp.path).hexdigest
    abort "SHA-256 mismatch for #{rel}: expected #{sha}, got #{actual}" unless actual == sha
    puts "OK #{rel} (#{size} bytes, sha256=#{actual})"
  end
end
