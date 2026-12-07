class Belt < Formula
  desc "Fast, zero-dependency Rust developer toolbelt and MCP server"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.7.1"
  license "MIT"

  depends_on "alanrsoares/tap/belt-fanout"
  depends_on "alanrsoares/tap/belt-jwt"
  depends_on "alanrsoares/tap/belt-portkill"
  depends_on "alanrsoares/tap/belt-pr"
  depends_on "alanrsoares/tap/belt-webdriver"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-arm64.tar.gz"
      sha256 "842628c882d48f2c8ef3ca13e46f8547bb7ba7f1d9bfd0b8aa4d46d20afb863e"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-x64.tar.gz"
      sha256 "f4215b291dfadd8fd0754c8a4d9e2ac3bbada0fb5c8b2fdec6feccaf3788e5c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-arm64.tar.gz"
      sha256 "4a80b34893ac8a75da98550486538e0383622af2546f2497e2483de915b3ef7e"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-x64.tar.gz"
      sha256 "63a244190d2175a600adbf4a2f8b05170462345dfae15936e8882916a8224fcc"
    end
  end

  def install
    bin.install "belt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt --version")
  end
end
