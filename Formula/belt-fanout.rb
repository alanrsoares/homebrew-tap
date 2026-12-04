class BeltFanout < Formula
  desc "Concurrent task and quality-gate runner with DAG and git diff filter"
  homepage "https://github.com/alanrsoares/belt"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-arm64.tar.gz"
      sha256 "8cf1c0f9fb32e75bfbaeaca8e4b7fe50a22ca5b3def3b30fc67dcfd848516d2a"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-macos-x64.tar.gz"
      sha256 "edb0bd904c7620206507696225f85f5d2bee5f112b3edf2a810854fd2bf9c0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-arm64.tar.gz"
      sha256 "c5052d6cbc6ddcb558b39539067d498d5581be1317bc1f1ef826158cc16967a0"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/fanout-v#{version}/belt-fanout-linux-x64.tar.gz"
      sha256 "b053ec58cdb96da185c577fb411cb7ccd1d8086230cef96776fb7003d55064bb"
    end
  end

  def install
    bin.install "belt-fanout"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-fanout --version")
  end
end
