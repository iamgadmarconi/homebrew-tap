class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.15"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.15/tuna-3.2.15-darwin-arm64.tar.gz"
      sha256 "61864d3890a085c7df20a44a5ca6779a17abeff7ee10974ae583e7c5165f3c2b"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.15/tuna-3.2.15-darwin-x86_64.tar.gz"
      sha256 "6c1ea3060a152d06cc3bc1011265562dc4fb7881bd7f9cfd08a63a6816f8b76f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.15/tuna-3.2.15-linux-arm64.tar.gz"
      sha256 "460a74ca7acd983f3079a68e17da74aed02eb8bd8207d2ade2856df983646a41"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.15/tuna-3.2.15-linux-x86_64.tar.gz"
      sha256 "88704b5bbcf8623cc8694013c9de483b7a0894e71b3e048c98e87c3ab73d1c92"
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
