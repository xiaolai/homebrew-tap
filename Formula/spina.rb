# typed: strict
# frozen_string_literal: true

class Spina < Formula
  desc "Day-1 multi-platform pure-native Contract, Codegen & Guard Kit"
  homepage "https://github.com/xiaolai/spina"
  VERSION = "0.3.1"
  license "MIT"

  depends_on "node"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-arm64.tar.gz"
      sha256 "5585e546e4ab76abd89c3e90b479888bba89921fd199ffcb4663b31e6eb8d528"
    else
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-amd64.tar.gz"
      sha256 "b84749ca2d904c968a195b15257cd3d4a606b3ff0fcac5b81c3792d3d53bc097"
    end
  end

  on_linux do
    url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-#{VERSION}.tar.gz"
    sha256 "6a8e75561a67cb943e4208f7785d75620c0d64a6ae7e813dc0fb72fb12c5d6ea"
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
