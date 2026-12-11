class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.1/tuna-1.3.1-darwin-arm64.tar.gz"
      sha256 "b59569c2661034a75136ced09503dc6ac7237c6c83506686242d78e6ba015cf4"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.1/tuna-1.3.1-darwin-x86_64.tar.gz"
      sha256 "7c33e094c1d2cb23b5fff3eeeabfb6e80f0e2c628cdb6d163745c62860fe0112"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.1/tuna-1.3.1-linux-arm64.tar.gz"
      sha256 "a121e57c29016c3bff23709ee7b560a1a6da71a782e9603db0c9a61a5b7a031a"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.1/tuna-1.3.1-linux-x86_64.tar.gz"
      sha256 "4e6028b8fa9a1d2b8aee14a4b7b0e42124762a0b37b5f20fbd84377d9f42382d"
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
