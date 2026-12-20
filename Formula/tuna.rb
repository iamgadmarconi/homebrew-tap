class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.10"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.10/tuna-3.2.10-darwin-arm64.tar.gz"
      sha256 "50a3af291ecbc4bfd4187e01158b11d5324ed9351b963084a568e678e1089c3e"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.10/tuna-3.2.10-darwin-x86_64.tar.gz"
      sha256 "8f701ef5fc308ce618a9e4b998bc2845e25bcf75c5d31ca998b453176a1df8d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.10/tuna-3.2.10-linux-arm64.tar.gz"
      sha256 "d09b87cddb84882fd2f4d91d6687ee575e0c8d4eea2663e3b0b5e7e242f941e4"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.10/tuna-3.2.10-linux-x86_64.tar.gz"
      sha256 "c184503dbfd0ff96db3ab994d79e076978e89b817209241b60cc87978857ad49"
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
