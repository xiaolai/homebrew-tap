# typed: strict
# frozen_string_literal: true

class Ianus < Formula
  desc "Cross-platform Rust local AI provider runtime and ACP v1 stdio server"
  homepage "https://github.com/xiaolai/ianus"
  # A constant, not a `version` stanza: the URLs below are built from it, and
  # `brew audit` rejects a `version` whose value it can already scan out of the
  # interpolated URL. Brew derives the version from the URL instead.
  VERSION = "0.1.0".freeze
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/ianus/releases/download/v#{VERSION}/ianus-darwin-arm64.tar.gz"
      sha256 "9f257aaa1b6b74b4154318a25b0e25e568169184ae82cfa1aaa513d5180cfac5"
    else
      url "https://github.com/xiaolai/ianus/releases/download/v#{VERSION}/ianus-darwin-amd64.tar.gz"
      sha256 "33484d82b3625fe540207435b521ae6abf17ff774da1a3c09146432adf3a66ef"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/xiaolai/ianus/releases/download/v#{VERSION}/ianus-linux-amd64.tar.gz"
      sha256 "793a67f5465ed770f693ad703640594b297ab2b74e8bcdf5551eec214fb1833b"
    end
  end

  def install
    bin.install "ianus"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ianus --version")
  end
end
