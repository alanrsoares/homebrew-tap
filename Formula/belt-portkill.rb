class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.9.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "10ef0b6d25b3eceeee2054c59b880320970d6621a069a4a1391004955e5c7723"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "db55681f7cb2c9e4fdb653f181ecda8e38971b0a1d182b875992968f5acde8e2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "c5d0d82b1ba054f1ea5cbd9773e663bcad00886ad2dcc8ee2a4fac9ee611afed"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "376ac640822522531810e2422b06bcc1170771b3814f117743bd8e9b68a3a8f0"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
