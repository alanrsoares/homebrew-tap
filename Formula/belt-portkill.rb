class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.8.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "167ea6db092a37201c8141259dd580c724dd56cd959e956cb4c95f4bfb49f76a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "4cecb393e594dfa5f7869cf3698d32f0a444f4fc2892d5f3afaa690b5d80bc22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "017c7aa0df2a90aa5088718b15771f802b13f4d264312dddb42a88e408e47374"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "13ab90433948a93ea2195fa236eb35819b1c270c65d72fc2d56d6e14c73c375f"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
