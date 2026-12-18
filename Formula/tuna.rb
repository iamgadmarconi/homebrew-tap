class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.3/tuna-3.2.3-darwin-arm64.tar.gz"
      sha256 "3be225fca114a6bbcfc76fb1c4ad6b87aa5bd86a9bd87b52fb2373852993bb70"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.3/tuna-3.2.3-darwin-x86_64.tar.gz"
      sha256 "7dbee921c36d948b23ab2a1c07fe6a7931f16c2388dc773dc70aca68a032c9fe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.3/tuna-3.2.3-linux-arm64.tar.gz"
      sha256 "1908e3a1644e89e6a814f5cd5969391567d3a1410d8b6ac8f0b8be4aa82b0ba1"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.3/tuna-3.2.3-linux-x86_64.tar.gz"
      sha256 "fa3ed6b641a1a7b9c0ac45b0390ff789baa7f02570ad000609833a307e20d250"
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
