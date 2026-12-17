class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.0/tuna-3.2.0-darwin-arm64.tar.gz"
      sha256 "df6091ef1b79462293b19360296eb6e4dc0ff79d3a70f737e8879ae9b7e16850"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.0/tuna-3.2.0-darwin-x86_64.tar.gz"
      sha256 "6559caa5eb571c04229e9592623c071fdc038616cc8a0d07d1490859b1397bdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.0/tuna-3.2.0-linux-arm64.tar.gz"
      sha256 "e9cda0b0be940969873e2b5f20e92ab4caee4683071fe32b99b4401875b83b7e"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.0/tuna-3.2.0-linux-x86_64.tar.gz"
      sha256 "2fe24bf92765bba5c747879a4daede6146c7a2044b1a117fdb03690e0d46821f"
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
