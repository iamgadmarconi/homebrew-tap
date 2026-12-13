class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.5/tuna-2.3.5-darwin-arm64.tar.gz"
      sha256 "8974c00b35ab69acfc51b90d2a4782dbde30494a2b1e49e35058604e305aa015"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.5/tuna-2.3.5-darwin-x86_64.tar.gz"
      sha256 "d8e45e68f2fb1ef3e7d5185d9e2d969dda96858e118e52424f139be931560918"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.5/tuna-2.3.5-linux-arm64.tar.gz"
      sha256 "3465e6845b853c51f5d7db0c741da21bf47f6ccd79908cc7bee8804c4200f488"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.5/tuna-2.3.5-linux-x86_64.tar.gz"
      sha256 "454d7c5fa51def72e1ef345e2360147d4fd5af316bed2e7da15f1b6e6e6dd627"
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
