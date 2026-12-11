class BeltWebdriver < Formula
  desc "Browser automation CLI with persistent sessions and screenshots"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.15.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-arm64.tar.gz"
      sha256 "eb0e9d930937cc2d7a2a1c78d7477ca3a4e44a7d532cfeb27e38520bb2e06a1c"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-x64.tar.gz"
      sha256 "edd1f67fca7fdf8332e629563c94becadfd975ac9f1f571667a91b300157759d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-arm64.tar.gz"
      sha256 "b40af36c8b0ae9f842f4ad04ea5e9c7568988d8ff241dccbc4ad00f570833655"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-x64.tar.gz"
      sha256 "ab17b43f708f7176ef77da0a10cce116c4208c6108d44f5d6d7e63de121332d6"
    end
  end

  def install
    bin.install "belt-webdriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-webdriver --version")
  end
end
