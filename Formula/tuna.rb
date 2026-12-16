class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.5/tuna-3.0.5-darwin-arm64.tar.gz"
      sha256 "258a68280e588b98852c57ccd0256f18a7e7bcf9f4150c266153a05408a752ca"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.5/tuna-3.0.5-darwin-x86_64.tar.gz"
      sha256 "0afca1cf6e3c2e0f625512f4b3614cdf0291a47db00cee51e6bc8975a8dbf512"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.5/tuna-3.0.5-linux-arm64.tar.gz"
      sha256 "b90cf8730a169499ca95f64462626d7f49355dc97609dea3bcbbec43edf525a2"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.5/tuna-3.0.5-linux-x86_64.tar.gz"
      sha256 "0b8c5b27d35078f25a9e94c9e38fad602da89b02554a421ab9c2019fb3c64537"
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
