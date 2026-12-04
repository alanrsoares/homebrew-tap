class BeltPr < Formula
  desc "Terminal GitHub pull request overview and media uploader"
  homepage "https://github.com/alanrsoares/belt"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-arm64.tar.gz"
      sha256 "6c3c6a061e1dd736c66a9d035b99e0a19de80ff16fe95d87450172b9ec963676"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-macos-x64.tar.gz"
      sha256 "6cc4396392997a58bd8bf82095ce0ff43207b7af7fb9cc2eda3e527d02b20737"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-arm64.tar.gz"
      sha256 "732cc6e2272e7b9377c10e6e5929f175b4b9aac9aaa87d7a9c29e8aa414f9932"
    end

    on_intel do
      url "https://github.com/alanrsoares/belt/releases/download/pr-v#{version}/belt-pr-linux-x64.tar.gz"
      sha256 "1a44fafb21b1ad254dc749dc2a188af3619ffd77c78e320375e870b82ee157c1"
    end
  end

  def install
    bin.install "belt-pr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/belt-pr --version")
  end
end
