class Belt < Formula
  desc "Fast, zero-dependency Rust developer toolbelt and MCP server"
  homepage "https://github.com/alanrsoares/belt"
  version "0.5.0"
  license "MIT"

  depends_on "alanrsoares/tap/belt-fanout"
  depends_on "alanrsoares/tap/belt-jwt"
  depends_on "alanrsoares/tap/belt-portkill"
  depends_on "alanrsoares/tap/belt-pr"
  depends_on "alanrsoares/tap/belt-webdriver"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-arm64.tar.gz"
      sha256 "0654312e80242bccc8e0c66248ee7b1ba92407eaf4c569385910c104af6ff362"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-x64.tar.gz"
      sha256 "9e5cb21836d282ccae158130da82bd41f9b49b21fc731663a00f3306ddfc0e51"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-arm64.tar.gz"
      sha256 "6c31d2f8a72a678288e5a7cdffecd4cd80ba39332dd5e17f024c6e9c29282817"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-x64.tar.gz"
      sha256 "8e6f7d1009f6e41fa8a940a9a27dd7d0212a069d927acabf369ea0c331da1f64"
    end
  end

  def install
    bin.install "belt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt --version")
  end
end
