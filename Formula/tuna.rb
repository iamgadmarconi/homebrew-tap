class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.1/tuna-3.1.1-darwin-arm64.tar.gz"
      sha256 "94b1631185eb3c9c6120bd93bef60a5b785b3e494d817621366030d65e6b20ff"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.1/tuna-3.1.1-darwin-x86_64.tar.gz"
      sha256 "ad87be65952bdd2dd5e1750755102421fa391ef672567b7fb1f3583678e4dfc0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.1/tuna-3.1.1-linux-arm64.tar.gz"
      sha256 "4988e5b0e075af33a1166d6add7df0a2b929382cc42a7500e967f7b64fb2125f"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.1.1/tuna-3.1.1-linux-x86_64.tar.gz"
      sha256 "da802a3e05ea145881ffe4a74ea94af4ff736d7ba2c2c16e31d966378decc849"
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
