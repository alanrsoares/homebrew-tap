class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "2773f304d326d183b002f95ef4f564427bb1519d20c2d3a9025dfec53391c28d"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "8c0bd1674da1f84aa4f0d5b8fb7dbeebf73d603915e49330e61a9f0df3314316"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "1319c59533da8df5634a7d967495ac2d310351ac4c5078d4751e60954127064d"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "84ec5638aca31932d8095669fc48672f70979349ee606ec2d1736b5a7d34ffa2"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
