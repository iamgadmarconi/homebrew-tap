class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.0/tuna-1.3.0-darwin-arm64.tar.gz"
      sha256 "bae34eaf49ec5f616766c6e7e3479c2ef2c07c1d8b91e4176c28999d0fc9f2a4"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.0/tuna-1.3.0-darwin-x86_64.tar.gz"
      sha256 "d0375fdb3917bc833a36843d9c11f27fd98825e019d81885fb2c21eb7a802fbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.0/tuna-1.3.0-linux-arm64.tar.gz"
      sha256 "349b3a6470604507410beecc23d573b33f08161a1e16c3a6a51d9a2bd3ff347d"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.0/tuna-1.3.0-linux-x86_64.tar.gz"
      sha256 "f4b2820211b21a023fbe6a9d696492228ea1ce05caad235cab8a247cb665d8c0"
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
