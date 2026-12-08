class Belt < Formula
  desc "Fast, zero-dependency Rust developer toolbelt and MCP server"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.8.0"
  license "MIT"

  depends_on "alanrsoares/tap/belt-fanout"
  depends_on "alanrsoares/tap/belt-jwt"
  depends_on "alanrsoares/tap/belt-portkill"
  depends_on "alanrsoares/tap/belt-pr"
  depends_on "alanrsoares/tap/belt-webdriver"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-arm64.tar.gz"
      sha256 "cc0dd58e4e3e8ecf38c13589aba8089afa2d84f20eb5181dad3b54ca4b329d5d"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-x64.tar.gz"
      sha256 "a2f0b600be30bcac4ba895d1f3f850b854bd2b9d7b7384a04ded9243873e0a12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-arm64.tar.gz"
      sha256 "e2e3ebd93ec5efd3a8ad59b8c0cbf2c13bad919c0c94a29f2040c2172e4b9255"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-x64.tar.gz"
      sha256 "81bfd8276e96236a23fa35c7462f3c37fbec99a682a5710ed36cce237b07883c"
    end
  end

  def install
    bin.install "belt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt --version")
  end
end
