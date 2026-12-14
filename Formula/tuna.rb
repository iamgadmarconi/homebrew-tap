class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.3/tuna-3.0.3-darwin-arm64.tar.gz"
      sha256 "b390a62910b21270c5d683d43b5858270695c4a1b4ac63ff95ae96ccf9c10f75"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.3/tuna-3.0.3-darwin-x86_64.tar.gz"
      sha256 "5952221d5c4d3dfd23caf2d6163ee61cfee62fad45635b4effaa4a710e26b893"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.3/tuna-3.0.3-linux-arm64.tar.gz"
      sha256 "7931cce67c986c74d344a67c29626abe75aa1516f047a70aec0a04593e047ed2"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.3/tuna-3.0.3-linux-x86_64.tar.gz"
      sha256 "23317a31f5fcd3c73e596b4b6670878375a2286848e82477328110ae26114b92"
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
