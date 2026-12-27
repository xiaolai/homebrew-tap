# typed: strict
# frozen_string_literal: true

class Spina < Formula
  desc "Day-1 multi-platform pure-native Contract, Codegen & Guard Kit"
  homepage "https://github.com/xiaolai/spina"
  VERSION = "0.4.0"
  license "MIT"

  depends_on "node"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-arm64.tar.gz"
      sha256 "6e03cc397e44c2819c646028fcf3b2caecab055e7fff1b4d766831f83e56ab4c"
    else
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-amd64.tar.gz"
      sha256 "82fa9c9c21b78b1785685c67dd5378547a5b5be1b84e3d01e0d7c5acfe8aebad"
    end
  end

  on_linux do
    url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-#{VERSION}.tar.gz"
    sha256 "fba03926707cf12c4ce8063cb0cb109dfff4236c86dfac2928cbacc592f385fb"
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
