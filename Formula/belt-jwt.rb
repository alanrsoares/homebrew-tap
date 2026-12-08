class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "cdfafb39717cc990ac0b0cc6e1ba71c7ec2c85cff5c2e7e77979e7e9a4a2ebd1"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "b15cf502240da2e189ccaf44935c282770ad778836b7b586a97f442c7f7ef7d4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "6c0757b211f848bdad3ec089e7145c62bcc6e51254dbaade0c27432919bc74b9"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "99236780f5a70efeb6be1ad336bd5b9f0a09fab709a40872d543e54732f66c39"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
