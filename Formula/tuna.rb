class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.0/tuna-2.1.0-darwin-arm64.tar.gz"
      sha256 "97d0251ff9dd1beb7e1f2398f92b7c5562497cc9ae48d5ce5aa526340db644dc"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.0/tuna-2.1.0-darwin-x86_64.tar.gz"
      sha256 "bc053a5886428766137884556152de59d7e502d69264799e643c2c929d18d083"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.0/tuna-2.1.0-linux-arm64.tar.gz"
      sha256 "73f2b65123f1f99d9269640c633566fe5b65e1efe90da9bfabeb747a4da98ad8"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.0/tuna-2.1.0-linux-x86_64.tar.gz"
      sha256 "8f00ceced4fbd4a27fc6c58dab142b9fcdfe0f6e5c7140feadbbfba0dc73a03a"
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
