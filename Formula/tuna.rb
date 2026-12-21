class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.11"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.11/tuna-3.2.11-darwin-arm64.tar.gz"
      sha256 "d003085a79d5b826114cec751f0ead5e84ebeb1dee66ce61e530d8299e7acecf"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.11/tuna-3.2.11-darwin-x86_64.tar.gz"
      sha256 "ee6e6634756644d9c5c3008b212645cb4977fdbb35dd59ee6a61060674f6fe3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.11/tuna-3.2.11-linux-arm64.tar.gz"
      sha256 "af77d9ac354f50f376853e659585d739adbcfcce2654841a44b3ae752cae5488"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.11/tuna-3.2.11-linux-x86_64.tar.gz"
      sha256 "2a787b4844067bee73f3c0ddff905a0bfa66ebd6b2eab92713c1e4efa4936548"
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
