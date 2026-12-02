class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.1/tuna-1.2.1-darwin-arm64.tar.gz"
      sha256 "e0947c2af932a842d1083e88be98a72d50d4c8bf0f5b0fb3775adddcbd6264b5"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.1/tuna-1.2.1-darwin-x86_64.tar.gz"
      sha256 "f64257d67e635d2ebd74094040e03d31c58e63f327f71cc41acac021927aa5af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.1/tuna-1.2.1-linux-arm64.tar.gz"
      sha256 "ca4d9505b1dc34f381c226da33d11c4f0a23a95a41890c40499f71399365b7be"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.1/tuna-1.2.1-linux-x86_64.tar.gz"
      sha256 "c3e1176b6c181c4f035830118cdeadb3a7a29acb10840142511a9c29ec428ed2"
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
