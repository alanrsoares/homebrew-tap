class Belt < Formula
  desc "Fast, zero-dependency Rust developer toolbelt and MCP server"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.9.1"
  license "MIT"

  depends_on "alanrsoares/tap/belt-fanout"
  depends_on "alanrsoares/tap/belt-jwt"
  depends_on "alanrsoares/tap/belt-portkill"
  depends_on "alanrsoares/tap/belt-pr"
  depends_on "alanrsoares/tap/belt-webdriver"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-arm64.tar.gz"
      sha256 "d906b56fd5033d85bab264b3550e36a9a2ff2e43ee59e6640393196b399dc1bd"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-macos-x64.tar.gz"
      sha256 "372dc1506d0aeb68e296eb6a0c6ad89d8839e598cc53120fb842d2149f1a153e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-arm64.tar.gz"
      sha256 "b2cfdf79b83f065e8c18c695b85b4acf959bd44cd122a094056a4d0328417552"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/belt-v#{version}/belt-linux-x64.tar.gz"
      sha256 "75335277aef74738379d7fa37325d77a581f583f55d2deafc41e074b9b709ffc"
    end
  end

  def install
    bin.install "belt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt --version")
  end
end
