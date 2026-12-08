class BeltWebdriver < Formula
  desc "Browser automation CLI with persistent sessions and screenshots"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.11.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-arm64.tar.gz"
      sha256 "b9cebca87332b03420339d684d552a18e8d88b8dc163392d14fd7157a64d9693"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-x64.tar.gz"
      sha256 "56ca0f913eb558054b790cb3f4db814ac0107298fd2db043c941da6ef65d98a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-arm64.tar.gz"
      sha256 "6bab75e6f32938cb91af17f5c5d359eea04d52182c14bb9bd74c614224afe053"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-x64.tar.gz"
      sha256 "f7d6b1fdc674f66f7f4c6e0ff7bc71aaee3e4d71b9ffa07310df712d38bc56e4"
    end
  end

  def install
    bin.install "belt-webdriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-webdriver --version")
  end
end
