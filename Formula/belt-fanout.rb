class BeltFanout < Formula
  desc "Concurrent task and quality-gate runner with DAG and git diff filter"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.8.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-arm64.tar.gz"
      sha256 "be6063e023fc7a1955d3f5a3b274ec67fbbb1b98958716f359b3fe3dc256ac8c"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-x64.tar.gz"
      sha256 "77fa938dfe01060b136063f31bd56f3e6f01a52556316cae1f5b626614970cb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-arm64.tar.gz"
      sha256 "0014d593e1def6fa682c790653da123ccf13a07c7d76fbaabe3c6dd07564c3e9"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-x64.tar.gz"
      sha256 "dc221ef3636aecaca6c922a9b5ebb46e06522d0f1936c21ecb178f69c345d5ff"
    end
  end

  def install
    bin.install "belt-fanout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-fanout --version")
  end
end
