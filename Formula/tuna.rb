class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.4/tuna-2.3.4-darwin-arm64.tar.gz"
      sha256 "5bb1a7e9d31dec9bbfa3ad42993dc17f9a42d772f2dbe1186e956672a567bc2a"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.4/tuna-2.3.4-darwin-x86_64.tar.gz"
      sha256 "04667387f74db66d1e62d093383e2ea5eab31ee5ef80c06931addf106bd761bf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.4/tuna-2.3.4-linux-arm64.tar.gz"
      sha256 "a3040c97cb5bc6f9a122500de6d1a8eef13c44180ddac871d565a86bad6cf7d6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.4/tuna-2.3.4-linux-x86_64.tar.gz"
      sha256 "1625482181c5e69445b20ded28309f2f95e5e24983a071fa1556e75bfad5ad43"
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
