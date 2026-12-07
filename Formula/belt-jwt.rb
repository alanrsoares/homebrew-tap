class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "b9e92b23a15d9f217b83fda92c1b9111175fafff1426307f5d2bc23c8162d204"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "e1d368dafeb875392dc1de5046dd3714c5f200ac0817a598eebd6ead0e6d8d42"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "2766229a1d4cfb770dd5356bc6ff1d73d7128dcea4a168016435b5275aafd6b7"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "ca80bc01aaf54f30044759036c5f487a615208d6744c4bb80802bbe217e78b51"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
