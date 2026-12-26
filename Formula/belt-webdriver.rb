class BeltWebdriver < Formula
  desc "Browser automation CLI with persistent sessions and screenshots"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.21.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-arm64.tar.gz"
      sha256 "252745af28f7e8689aabbea8e4695c51c7e6d83e4eaa1093260ba0757a8fa0b1"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-x64.tar.gz"
      sha256 "fe03110c345305bd5b445be837b5ef5504407ce830f50192c026d8e9d528c2e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-arm64.tar.gz"
      sha256 "fb6e263539f8d29ef4287235c4a2991d62f18f6bb24b9c11c8c1a001e202f707"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-x64.tar.gz"
      sha256 "2bc4ce82a87902cfd31e7d165782e21d3dabc9fb9d649e69799f0fc53381515a"
    end
  end

  def install
    bin.install "belt-webdriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-webdriver --version")
  end
end
