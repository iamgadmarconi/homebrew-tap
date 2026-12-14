class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.1/tuna-3.0.1-darwin-arm64.tar.gz"
      sha256 "a65d5f34c8b709c38b36ba5587927c21babc6d28581f7f0752cacc3281c38a96"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.1/tuna-3.0.1-darwin-x86_64.tar.gz"
      sha256 "f1aee29932d625b9cdc0e6530281c0a52e54783b9a58eea5fbc104e3567ce38b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.1/tuna-3.0.1-linux-arm64.tar.gz"
      sha256 "8d238967700276a529e473cee46a569a0af38862520319d48a8faea2158ce32c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.1/tuna-3.0.1-linux-x86_64.tar.gz"
      sha256 "0353451a92220708ea50ff918ff749c12fb668b73c4cefb9e8ff6bdd83e6fa50"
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
