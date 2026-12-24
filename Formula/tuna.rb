class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.18"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.18/tuna-3.2.18-darwin-arm64.tar.gz"
      sha256 "08223d0f98e43255e7f980a5ff524ef6bce60ab249fc186b725e03aa181eb2f2"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.18/tuna-3.2.18-darwin-x86_64.tar.gz"
      sha256 "5e53d9afc0cfd6db92dd60be2bbe08fbd32ee16413c852bb17be4f0c86830d36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.18/tuna-3.2.18-linux-arm64.tar.gz"
      sha256 "a8133f5a86f80939e8035c2cad83fa327ddd6eff5cb58e0d4a935e19592fcb68"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.18/tuna-3.2.18-linux-x86_64.tar.gz"
      sha256 "1bc27d8f80f8e42a52485e484d4ccabbf2ee1600f47d2ff7880d585d14872e85"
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
