class BeltJwt < Formula
  desc "JWT decoder, claim extractor, and timestamp humanizer"
  homepage "https://alanrsoares.github.io/belt/"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-arm64.tar.gz"
      sha256 "5dd993b4dc3f6d12b5c7286b82d0b0a99c48613385bf64cbd5baafb0d8988fef"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-macos-x64.tar.gz"
      sha256 "bb2e0afdf68845e18310def401b901c5d4d65d2be0badbe1b0903bb85c2520f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-arm64.tar.gz"
      sha256 "51435df41d5227d3df669d154135ccc37b664ec346663a8fae6c0001eeec9e50"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/jwt-v#{version}/belt-jwt-linux-x64.tar.gz"
      sha256 "4457d55593787fc5f4a0382c1a20bcb8a76f089ae2daa48715a6b3824cd204c3"
    end
  end

  def install
    bin.install "belt-jwt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-jwt --version")
  end
end
