class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.9/tuna-3.3.9-darwin-arm64.tar.gz"
      sha256 "8cbc009e1da08cb8e4e154dab40beaefbfa650a4c58a0d968411dc2eee8b07c1"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.9/tuna-3.3.9-darwin-x86_64.tar.gz"
      sha256 "2324c5bef39d0624e53b699edb9e44e85679ccfaf193a9382c89654ff31bd4cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.9/tuna-3.3.9-linux-arm64.tar.gz"
      sha256 "7b9f42f3d393b5a24d2382b94fa2914f8401a14d345404a983d3c481e185f924"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.9/tuna-3.3.9-linux-x86_64.tar.gz"
      sha256 "e9850dc84a1180d7e9ee3a9882b21a13387d652a3dd2051e60ffce3ae1f33244"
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
