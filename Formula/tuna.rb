class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.0/tuna-3.0.0-darwin-arm64.tar.gz"
      sha256 "0a68fdd0126de138ddcfd8209b65a1762af985f7c655177636cff7d77069367b"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.0/tuna-3.0.0-darwin-x86_64.tar.gz"
      sha256 "a9286718579a0c3cefe10a31dec680b35dc249f2e06a2b01326d7837bb10bcc6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.0/tuna-3.0.0-linux-arm64.tar.gz"
      sha256 "b8aab004954a1817050ef2b86c1ba05261a60bed0c00374f9b3dec1182db7f5c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.0/tuna-3.0.0-linux-x86_64.tar.gz"
      sha256 "2dd26e1d653d7b40ba72417b4440a3eeaa9ab141dc79bd1bba9d7be2f6aed8fc"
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
