# typed: strict
# frozen_string_literal: true

class Spina < Formula
  desc "Day-1 multi-platform pure-native Contract, Codegen & Guard Kit"
  homepage "https://github.com/xiaolai/spina"
  VERSION = "0.2.1"
  license "MIT"

  depends_on "node"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-arm64.tar.gz"
      sha256 "8a3469bbdc740b14290cf141097cceef7456a7dc38958ccccbb75e3ce5411e90"
    else
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-amd64.tar.gz"
      sha256 "5db46f657dd341304eee478990cb436fcba2a3413142ec6d0e15608baa48b0c2"
    end
  end

  on_linux do
    url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-0.2.1.tar.gz"
    sha256 "118ea3ed4d7ea1cf1c8fa7d96410339a9185de3e782a41f58f74baaabc9a57c1"
  end

  def install
    if OS.mac?
      libexec.install Dir["libexec/*"]
      bin.install "spina"
    else
      libexec.install "bin", "src", "package.json"
      bin.install_symlink libexec/"bin/spina.mjs" => "spina"
    end
  end

  test do
    assert_match VERSION, shell_output("#{bin}/spina --version")
  end
end
