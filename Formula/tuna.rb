class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.10/tuna-3.3.10-darwin-arm64.tar.gz"
      sha256 "e549606952a4e0492aedb24a659a2b0f9c878e61f1afa9b696e273fe6c2a037a"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.10/tuna-3.3.10-darwin-x86_64.tar.gz"
      sha256 "230543e4b3ffb0284af1bea946808795f058c9d1abb66ce1442565fde6933dd2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.10/tuna-3.3.10-linux-arm64.tar.gz"
      sha256 "101de1233da2a5d89deae2c688d4e4918ca312a673f94dd2ae417f575c1786ec"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.10/tuna-3.3.10-linux-x86_64.tar.gz"
      sha256 "61faba0ddfb0e81c9aefe6242355099e0feaf065c53f5b911fb1bdd99296a1cb"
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
