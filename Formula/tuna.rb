class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.1/tuna-3.3.1-darwin-arm64.tar.gz"
      sha256 "347ccf8de8aebab24edb95e2104db2055da59ee781d94a59a6490c13e31d8748"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.1/tuna-3.3.1-darwin-x86_64.tar.gz"
      sha256 "8fbf848420a406b95217e8fe9533b2392b6fe5197e7521d902971121a222e98a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.1/tuna-3.3.1-linux-arm64.tar.gz"
      sha256 "1a7e543c12595d2b76153bf75cf01d1b5adb8c4ec3b6b6891749c152598e7ed3"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.1/tuna-3.3.1-linux-x86_64.tar.gz"
      sha256 "793a4c4fbe5c18d7db2c5bc6ad64d8ed5d52b3a79d904d60d85c1667f4277313"
    end
  end

  def install
    bin.install "tuna"
    bin.install "TunaDesktop.app" if OS.mac?
    prefix.install "LICENSE", "NOTICE", "THIRD_PARTY_NOTICES.md", "README.md"
  end

  # No service: Fish and the CLI share tuna's own daemon lifecycle.
  # Linux archives have no desktop host and no x264 runtime dependency.
end
