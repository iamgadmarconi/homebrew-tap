class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.8/tuna-3.2.8-darwin-arm64.tar.gz"
      sha256 "18b1489cd6252e9000083bd4fd94a6b144c60100c868fa7b649d0196ad375ce6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.8/tuna-3.2.8-darwin-x86_64.tar.gz"
      sha256 "2efdd75152ca0b896012adbcad47a2d52336068682985c00c8590ede46906a14"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.8/tuna-3.2.8-linux-arm64.tar.gz"
      sha256 "359069c799706ac0ecb31211185f393a1284f95dc61f148197f290f2055c68ce"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.8/tuna-3.2.8-linux-x86_64.tar.gz"
      sha256 "28afc3acedfae601cc3b6f74ff8646cf7bf36898bac5f6f0f19ebe38c2b5200f"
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
