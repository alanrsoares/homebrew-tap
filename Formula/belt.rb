class Belt < Formula
  desc "Fast, zero-dependency Rust developer toolbelt and MCP server"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.7.3"
  license "MIT"

  depends_on "alanrsoares/tap/belt-fanout"
  depends_on "alanrsoares/tap/belt-jwt"
  depends_on "alanrsoares/tap/belt-portkill"
  depends_on "alanrsoares/tap/belt-pr"
  depends_on "alanrsoares/tap/belt-webdriver"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-arm64.tar.gz"
      sha256 "67d67c336c1c65eb07dc3f3fa5f5cd110593d958e300f23387ca9f17768da151"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-x64.tar.gz"
      sha256 "81bcb4cfbb47827ffe1d4a93b081767ad39e13ae5efd4d1f26a904cccf85cb8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-arm64.tar.gz"
      sha256 "7d9420f9e38caeb6fc4de3b0b721afc6e67cff746dd167229a1731f63481c8ce"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-x64.tar.gz"
      sha256 "8041aed27139e271e6056a992479569ef4addfa2f79b7a852c45fb1fd577dc86"
    end
  end

  def install
    bin.install "belt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt --version")
  end
end
