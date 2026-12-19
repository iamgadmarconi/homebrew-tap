class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.7/tuna-3.2.7-darwin-arm64.tar.gz"
      sha256 "4f6035553cf9bf88a5635f42fc305cdb3956b4c72656b7a7951448d7db5a90ef"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.7/tuna-3.2.7-darwin-x86_64.tar.gz"
      sha256 "f4b7c26e63c3bed29a76f93651cba07b4a43f1d1564e770c3c04e0a928a216ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.7/tuna-3.2.7-linux-arm64.tar.gz"
      sha256 "6223983ec6a5147ad755f9b68a559e04ad5337fedb6a53cce8c3060dca73cf95"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.7/tuna-3.2.7-linux-x86_64.tar.gz"
      sha256 "a7a9388fd23fa34097fc0ddeeb58d714fbc889d1389ff27cd9ca2d08d323728a"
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
