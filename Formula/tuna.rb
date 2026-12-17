class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.2/tuna-3.2.2-darwin-arm64.tar.gz"
      sha256 "f51569212e270f6ef0bf9dbd967d6fb80209bedfba2f9dba589fd55adcea1e34"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.2/tuna-3.2.2-darwin-x86_64.tar.gz"
      sha256 "aab102508f75a000ced3428d29f4875cbbce75b1539a94e1eef84bac18f86394"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.2/tuna-3.2.2-linux-arm64.tar.gz"
      sha256 "5579a34b1eb5d25a162f11197e5a3dc43560cc5db691c73606d07d5d9bd5ab22"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.2/tuna-3.2.2-linux-x86_64.tar.gz"
      sha256 "8451de54e28a3ac6dbc545fd7d23751c1f24753f7f81671ed3d450cfd2ba2550"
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
