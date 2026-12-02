class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.2/tuna-1.2.2-darwin-arm64.tar.gz"
      sha256 "2b1d085c951f1559a281f56384231680f69c2aba0665bab6d72ebac2405c87e7"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.2/tuna-1.2.2-darwin-x86_64.tar.gz"
      sha256 "973f6b104d863e63c1bf4cd6ea567439aa280bd869ec9bf469db0ab904e0b244"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.2/tuna-1.2.2-linux-arm64.tar.gz"
      sha256 "907a7a0af561e03ecebe04fe4ff814525df40322a9f70a736a6d4e9a13d82ba4"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.2/tuna-1.2.2-linux-x86_64.tar.gz"
      sha256 "cdafb9d580dab8a42f2049f2eb723bd56a64cc28bb79f1a11d6d9ebaac382487"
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
