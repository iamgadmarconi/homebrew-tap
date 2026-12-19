class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.9/tuna-3.2.9-darwin-arm64.tar.gz"
      sha256 "b294f58037b399dd89119c2eae73382c5c56405acadeb838c738ccc812e385c8"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.9/tuna-3.2.9-darwin-x86_64.tar.gz"
      sha256 "b5b035b85d79c9bdbe157d1b00db5524e6ff20037498840e8e0ab3327ab70111"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.9/tuna-3.2.9-linux-arm64.tar.gz"
      sha256 "d420ece8eb6474246f4a06b1ec17c2fbd552f00723010f58f0a84f53123a56eb"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.9/tuna-3.2.9-linux-x86_64.tar.gz"
      sha256 "d67066dcba6cd90b2ad9538eaefb1d153e4cbcb6557f56b2ca4956317c121591"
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
