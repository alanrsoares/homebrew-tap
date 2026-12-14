class BeltWebdriver < Formula
  desc "Browser automation CLI with persistent sessions and screenshots"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.19.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-arm64.tar.gz"
      sha256 "16f8a4d2cae88b0e8e8c8d990b9fe3c876a23065e220d569357b43dcff1a4366"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-macos-x64.tar.gz"
      sha256 "64198b157d057555d3fc0fa179c9e90ec1dac3df445c6b861b28db2e6ea27604"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-arm64.tar.gz"
      sha256 "56c554e8ea987fb7352d09db7635f925225f1db804c29530327353861c7beb11"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/webdriver-v#{version}/belt-webdriver-linux-x64.tar.gz"
      sha256 "4de38ad3387819461f0878e4396245711b7215b84b81f8b108bdc5362dd52eeb"
    end
  end

  def install
    bin.install "belt-webdriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-webdriver --version")
  end
end
