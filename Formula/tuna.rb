class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.0/tuna-2.3.0-darwin-arm64.tar.gz"
      sha256 "40b3f7663199b3418d053f618b854fb393272952e2c733fdc81e920929a3c92d"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.0/tuna-2.3.0-darwin-x86_64.tar.gz"
      sha256 "c9c8008617afc59c02354d2563dbdd2c0ea31bf10c6ab12418b36c66f79106a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.0/tuna-2.3.0-linux-arm64.tar.gz"
      sha256 "a08821d0f414a59a31b6d2fc3d866dc486b6bcecec99001c394b7e589001b3bd"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.0/tuna-2.3.0-linux-x86_64.tar.gz"
      sha256 "b8c437479b485c5324785842e511bddd8da529637c2d2ce4e3d489317e79a75e"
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
