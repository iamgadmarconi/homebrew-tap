class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.0.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.0.0/tuna-2.0.0-darwin-arm64.tar.gz"
      sha256 "22b5e47d68bb490f1278f2cdc9b594965365666e1a1a324af3f8354f989007ef"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.0.0/tuna-2.0.0-darwin-x86_64.tar.gz"
      sha256 "332161ae96fbb8dd2a768c334cfcd8306535abd6f4da5290e6a501b881b46600"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.0.0/tuna-2.0.0-linux-arm64.tar.gz"
      sha256 "9de384053b75e22ba21b8a65162c4be4fe6ad715a665a780b7a40c49049924f6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.0.0/tuna-2.0.0-linux-x86_64.tar.gz"
      sha256 "1708aa81f249d660f47a187209787ad5a68ee4cd958d62342589b0d5813e5861"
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
