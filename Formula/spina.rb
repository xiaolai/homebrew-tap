# typed: strict
# frozen_string_literal: true

class Spina < Formula
  desc "Day-1 multi-platform pure-native Contract, Codegen & Guard Kit"
  homepage "https://github.com/xiaolai/spina"
  VERSION = "0.5.0"
  license "MIT"

  depends_on "node"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-arm64.tar.gz"
      sha256 "cdbd89159f3c424963ae804b84072b5621342f49ce6eda7d6dc4302c1d79fe64"
    else
      url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-darwin-amd64.tar.gz"
      sha256 "4ed94df1b3054c3290edfcdcc4a06c1addc7bbd129b43c68d8d0ddbb4cb20c3c"
    end
  end

  on_linux do
    url "https://github.com/xiaolai/spina/releases/download/v#{VERSION}/spina-#{VERSION}.tar.gz"
    sha256 "61fb45773e30760846e8fdb735277bc8f677990f7cda1516fd50a46e30ffd19a"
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
