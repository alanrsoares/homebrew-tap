class BeltWebdriver < Formula
  desc "Browser automation CLI with persistent sessions and screenshots"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.19.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-arm64.tar.gz"
      sha256 "2464bec2f9c3d239f05a39cce7de9e52d9ed94ad6eea116d14e8ab58f32f81cc"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-x64.tar.gz"
      sha256 "09ab17ba1da36694295afd3f4a63994b2f41ac5674dbb454e1b1deb4d2ab4e07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-arm64.tar.gz"
      sha256 "201c0069386f70c8c818347d098bcfbf2fcea510c71f3e829128abe82a650693"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-x64.tar.gz"
      sha256 "a1fa7bedb05047e4fea98dcc855140eb5070db281743e86125f0693916a4d928"
    end
  end

  def install
    bin.install "belt-webdriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-webdriver --version")
  end
end
