class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.1/tuna-3.2.1-darwin-arm64.tar.gz"
      sha256 "0128ba3801f4081afd5a7a20e907cda10604c92e1ce2c051355f98b2bcf9853f"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.1/tuna-3.2.1-darwin-x86_64.tar.gz"
      sha256 "2950f1e1ecd2ec70991821386a6684abf53fbe49d9020500dbbe21ff285c9446"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.1/tuna-3.2.1-linux-arm64.tar.gz"
      sha256 "08a8697ec0a79686b62d338a9b0825487ddd347531ca767c5134e2e0ef996567"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.1/tuna-3.2.1-linux-x86_64.tar.gz"
      sha256 "63d9a9e90cfebc7c0dc101c992c42f0ead5f98c3a757527c2ef914107d28c5c8"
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
