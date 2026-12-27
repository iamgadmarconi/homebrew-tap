class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.3/tuna-3.3.3-darwin-arm64.tar.gz"
      sha256 "a326a89c73589943856376bc28da2a45aa86199c52f65bbe40b10c777ab44b09"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.3/tuna-3.3.3-darwin-x86_64.tar.gz"
      sha256 "a11506816fd15f74134dd247e83ec957e23b759318f8233aa3b5de40992147a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.3/tuna-3.3.3-linux-arm64.tar.gz"
      sha256 "cdd71c3c4e67d2222d818c3a0b6e5dcb48839eb86d552958092a28ea9f7b8ed6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.3/tuna-3.3.3-linux-x86_64.tar.gz"
      sha256 "dfe50c17ac42ea12895a1528c9664ca7ee446fbe2122b9e3f61c2a76fb334c23"
    end
  end

  def install
    bin.install "tuna"
    bin.install "TunaDesktop.app" if OS.mac?
    prefix.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md", "README.md"
  end

  # No service: Fish and the CLI share tuna's own daemon lifecycle.
  # Linux archives have no desktop host and no x264 runtime dependency.
end
