class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.6/tuna-2.3.6-darwin-arm64.tar.gz"
      sha256 "500f6cb0be4ad77bdf373be408c5c60d4df71eb9fc9fbf83c08673a7d5084d28"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.6/tuna-2.3.6-darwin-x86_64.tar.gz"
      sha256 "a10e500f45d722b6ad81bb8a496f32e4e53f80f146c8e302345cfc1ff40050d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.6/tuna-2.3.6-linux-arm64.tar.gz"
      sha256 "8bb047a24b1c06d3f271051f16b8578694c9850e93f371fd5005d703f910ed9f"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.6/tuna-2.3.6-linux-x86_64.tar.gz"
      sha256 "93137f08eef4141f8f35bbc34aee2bac7eabb926cf82beb751d804fd21dddc95"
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
