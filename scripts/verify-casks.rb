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
  url_tpl = txt[/url\s+"([^"]+)"/, 1] or abort "Missing url in #{rel}"

  targets = []
  if (arch_m = txt.match(/arch\s+arm:\s*"([^"]+)",\s*intel:\s*"([^"]+)"/))
    arm_arch, intel_arch = arch_m[1], arch_m[2]
    sha_m = txt.match(/sha256\s+arm:\s*"([0-9a-f]{64})",\s*intel:\s*"([0-9a-f]{64})"/m) or
      abort "Missing dual-arch sha256 in #{rel}"
    targets << [arm_arch, sha_m[1], url_tpl.gsub("\#{version}", ver).gsub("\#{arch}", arm_arch)]
    targets << [intel_arch, sha_m[2], url_tpl.gsub("\#{version}", ver).gsub("\#{arch}", intel_arch)]
  else
    sha = txt[/sha256\s+"([0-9a-f]{64})"/, 1] or abort "Missing sha256 in #{rel}"
    targets << ["default", sha, url_tpl.gsub("\#{version}", ver)]
  end

  targets.each do |label, sha, url|
    abort "Empty-file sha256 in #{rel} (#{label})" if sha == EMPTY_SHA

    Tempfile.create(["cask-", ".bin"]) do |tmp|
      tmp.close
      ok = system(
        "curl", "-fsSL",
        "--connect-timeout", "15",
        "--max-time", "60",
        "--retry", "3",
        url, "-o", tmp.path
      )
      abort "Download failed for #{rel} (#{label}): #{url}" unless ok
      size = File.size(tmp.path)
      abort "Downloaded empty file for #{rel} (#{label}): #{url}" if size == 0
      actual = Digest::SHA256.file(tmp.path).hexdigest
      abort "SHA-256 mismatch for #{rel} (#{label}): expected #{sha}, got #{actual}" unless actual == sha
      puts "OK #{rel} [#{label}] (#{size} bytes, sha256=#{actual})"
    end
  end
end
