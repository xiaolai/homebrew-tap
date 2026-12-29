# typed: strict
# frozen_string_literal: true

class Spina < Formula
  desc "Day-1 multi-platform pure-native Contract, Codegen & Guard Kit"
  homepage "https://github.com/xiaolai/spina"
  VERSION = "0.6.0"
  license "MIT"

  depends_on "node"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-arm64.tar.gz"
      sha256 "9629cd66c457c60be3709a4a77149d754eb6b33bf10dcbf025468476d7086385"
    else
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-amd64.tar.gz"
      sha256 "11dee5dc6b5dc2c4a51fd2c3ef2162aa99fbee99b1ade90e9317d06079107364"
    end
  end

  on_linux do
    url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-#{VERSION}.tar.gz"
    sha256 "7c05f3a6faf90e12554432778f4d7f7bb74d27adf10f13348f836addc2e26d82"
  end

  def install
    if OS.mac?
      libexec.install Dir["libexec/*"]
      bin.install "spina"
    else
      libexec.install "bin", "src", "packaging", "package.json", "README.md", "LICENSE"
      bin.install "spina"
    end
  end

  test do
    assert_match VERSION, shell_output("#{bin}/spina --version")
  end
end
