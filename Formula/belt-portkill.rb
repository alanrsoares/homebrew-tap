class BeltPortkill < Formula
  desc "Sub-millisecond port inspector and process killer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.7.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-arm64.tar.gz"
      sha256 "2decf0540c3ecee811db650606c25e1252f4f7cd2fe921bf3384d493d2a327e7"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-macos-x64.tar.gz"
      sha256 "26eda803bdf1c85e2cf92b8359ca7e4aada8ca9237cd2252855c179cc45e8bad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-arm64.tar.gz"
      sha256 "429c80f574b9571ef5d3caae0f4136c5484c998595e14ff999bae9264b199847"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/portkill-v#{version}/belt-portkill-linux-x64.tar.gz"
      sha256 "5d8318785a2d1b6cbefbc16de5a6abb4985c44452680626f0770ab1ed46c246c"
    end
  end

  def install
    bin.install "belt-portkill"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-portkill --version")
  end
end
