class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.4/tuna-3.2.4-darwin-arm64.tar.gz"
      sha256 "d9db1f0c132b78fc247bd38ad1405e1af9ce769b6ea3d56a653eff9922fdd577"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.4/tuna-3.2.4-darwin-x86_64.tar.gz"
      sha256 "87f48acb54a9d03c11e5e6e4f6bd66c0a90ac3acd448e6bca9b2bd43e2160d7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.4/tuna-3.2.4-linux-arm64.tar.gz"
      sha256 "23ecacad261bd1fe231675bd811c3ea2b12192b0576ef28e4ce862c401ce0e86"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.4/tuna-3.2.4-linux-x86_64.tar.gz"
      sha256 "7eb857e778ada5563129bfdf0b822074aa4fae4525990a330f6085e95e0c93d0"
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
