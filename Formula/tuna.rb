class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.6/tuna-3.3.6-darwin-arm64.tar.gz"
      sha256 "0a64776a50453f3f89a206c6eb998c2957c3687b2defb79a4b3a036fb5aa0980"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.6/tuna-3.3.6-darwin-x86_64.tar.gz"
      sha256 "62a4650e7fffbcd68426d3567d182a0964ba1731d9b053b8d4d89c43e131c206"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.6/tuna-3.3.6-linux-arm64.tar.gz"
      sha256 "01660f753b2647c641056e28a0e22de17e6d953440dd3b528cd94ead33313335"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.6/tuna-3.3.6-linux-x86_64.tar.gz"
      sha256 "199834e6e668bac4a8aea9dbc341f58fd969c8f76e3bfd85938f0128d4db96e5"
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
