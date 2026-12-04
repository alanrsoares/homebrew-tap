class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://github.com/alanrsoares/belt"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "d7d14af6482710ea8d5d6930b34ae773bdde66857240f2b901b3bafdb52157bf"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "1fc834e4520954c524eb4e453e50fbc75982454ec997349a9c14cf6eb523041f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "eb505eaed9176771ca9a062a96a8bc667cd4366063c92b9e4f8a53aa128c2b07"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "ed685dbdea5e4f88da3bdf140509c60f86ebb126350df4b8ff06557189002e05"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
