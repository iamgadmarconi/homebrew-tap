class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.0/tuna-3.1.0-darwin-arm64.tar.gz"
      sha256 "52affa7bc630a927a39486efb3be08b1dd1fd776d4de31b19f369433954ad489"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.0/tuna-3.1.0-darwin-x86_64.tar.gz"
      sha256 "563f4faf559fe907e1133929ba6d364b13aa3eb836125641a311bf593451a810"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.0/tuna-3.1.0-linux-arm64.tar.gz"
      sha256 "1bb92c2812730a6ac063ab5b8c0592b84ff49dde80c8fc11ce7e672579d305f7"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.0/tuna-3.1.0-linux-x86_64.tar.gz"
      sha256 "90108e59bfb4055b877d356d771af0be337bc7c34ee4dbfe51e14ccfafdee0bf"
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
