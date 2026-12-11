class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.2/tuna-1.3.2-darwin-arm64.tar.gz"
      sha256 "6f58d8870a5702b3cd4853435d5f5b0f32e4f6e35632c0c4c198d2ac21cbd110"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.2/tuna-1.3.2-darwin-x86_64.tar.gz"
      sha256 "d843cbaa9b4d6250240eb29f806316ebf0d27f5dfe6c82296519a1ab7fdb4be0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.2/tuna-1.3.2-linux-arm64.tar.gz"
      sha256 "5be5d3c6c34b7aee0f80d19a950eca0034a647f917617a542556cb09663b8d27"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.3.2/tuna-1.3.2-linux-x86_64.tar.gz"
      sha256 "96ca86da6f3516b48daedcb3509dc7f5f5802d8ca204f334a0261c1acbdba498"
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
