class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.4/tuna-3.3.4-darwin-arm64.tar.gz"
      sha256 "4b252f261f10c37f33b56bb6e304398b37df505e41fd9e9c10f85159de6ed43e"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.4/tuna-3.3.4-darwin-x86_64.tar.gz"
      sha256 "ac7142a739e71794c5289e7c62ec8990ad66ded909eba9d57f20b4f3e6f566d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.4/tuna-3.3.4-linux-arm64.tar.gz"
      sha256 "6d5dd89782b85b739652b06409716c1884de56fd672a52e972739ab91d3596a7"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.4/tuna-3.3.4-linux-x86_64.tar.gz"
      sha256 "0356ac75eb98189ae3c78e4ad7e336f647b8ba11b0180d9ad82d0df878388908"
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
