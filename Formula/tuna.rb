class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.7/tuna-3.3.7-darwin-arm64.tar.gz"
      sha256 "2946910386329836b758abf0399187675a251573504daf463820707b51b6f83e"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.7/tuna-3.3.7-darwin-x86_64.tar.gz"
      sha256 "85a8fc9cf71213e45cf7342d319a7081f95bf974b278b177bdc767392761c884"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.7/tuna-3.3.7-linux-arm64.tar.gz"
      sha256 "a469b49f0ef9184c0b8a04eb6a8e1d3ecc8a4fa6cc4ad18110dfa74128e26bf6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.7/tuna-3.3.7-linux-x86_64.tar.gz"
      sha256 "581891669dadf399227934cf20f6ef9fb0acbb42933042ea707c0dbfb10f64e7"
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
