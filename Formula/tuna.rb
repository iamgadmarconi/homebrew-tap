class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.2/tuna-3.0.2-darwin-arm64.tar.gz"
      sha256 "ef841b429bc7a913af1b0d2ea9c1622fecddcc379d52e0e3032e35b6ecea8492"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.2/tuna-3.0.2-darwin-x86_64.tar.gz"
      sha256 "5e5bafa420a5d4ed85ee674315a09036e4b35a57d93b015254300d30a5609139"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.2/tuna-3.0.2-linux-arm64.tar.gz"
      sha256 "8fe4a71980063b77e4723bb94a7e4ff4e14e2edced574c7a8bed16bd3f5b9f4d"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.2/tuna-3.0.2-linux-x86_64.tar.gz"
      sha256 "34e05c78900ba3b071af42e46f6c23103a5b6e79eddca35e7a28adf6b89f7f95"
    end
  end

  def install
    bin.install "tuna"
    bin.install "tuna-desktop" if OS.mac?
    prefix.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md", "README.md"
  end

  # No service: Fish and the CLI share tuna's own daemon lifecycle.
  # Linux archives have no desktop host and no x264 runtime dependency.
end
