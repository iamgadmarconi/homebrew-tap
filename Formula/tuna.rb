class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.3/tuna-2.3.3-darwin-arm64.tar.gz"
      sha256 "5246f0f9920907f655ef91bee452d4dbd2baf8e9e50420459869fe0a257a9edb"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.3/tuna-2.3.3-darwin-x86_64.tar.gz"
      sha256 "78cb0b480863f5890d1afc65d10998d4d5081653770ac45ae6da21351d231d28"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.3/tuna-2.3.3-linux-arm64.tar.gz"
      sha256 "af055e7b251681685a9ae938032d97bcb42f86d101804c8ea26be40c19321d4b"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.3.3/tuna-2.3.3-linux-x86_64.tar.gz"
      sha256 "bf54d6eec84d06da7594e52b7463a884ace4bdf0fe4c0fd9032d5eae6d8fe502"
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
