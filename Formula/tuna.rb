class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.0/tuna-3.3.0-darwin-arm64.tar.gz"
      sha256 "5fa56ba1863ac5a323481b5b475794d1c30b56930b3241dce7c24c380c9a9030"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.0/tuna-3.3.0-darwin-x86_64.tar.gz"
      sha256 "2907d4dad98c1b4939c9eecb4f28b9c345df44f20b7fef09f5b32a2e006eeb40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.0/tuna-3.3.0-linux-arm64.tar.gz"
      sha256 "7e87a24804ed939a0211d9cd9926127c2362a89bdc4024aaaea285e88913bdfa"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.0/tuna-3.3.0-linux-x86_64.tar.gz"
      sha256 "16d32d108e903d9d069218c4f369f186859f3e764bbf3b7a5f211db2d191a6fd"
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
