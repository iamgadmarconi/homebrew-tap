class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.8/tuna-3.3.8-darwin-arm64.tar.gz"
      sha256 "85e63ae13d2b2d2f8023247db96af0f8b73d2e0a265b013e421b7fe9ce960784"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.8/tuna-3.3.8-darwin-x86_64.tar.gz"
      sha256 "c507dbb4078aad5326a5c63c58ab43c385a87e881d6bc25b5ae23e0d318466b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.8/tuna-3.3.8-linux-arm64.tar.gz"
      sha256 "d2e35e0468d1fa2052b343929d230346a6c57ea527abf27ef74fe3505ce2336c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.8/tuna-3.3.8-linux-x86_64.tar.gz"
      sha256 "cb7d48bbac0062eff4e6bdbaba9c16008a127dff44ab36c8f5a01b1bd3a6a6a8"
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
