class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.14"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.14/tuna-3.2.14-darwin-arm64.tar.gz"
      sha256 "0e2c79440474c2ecf517891f5ebcfb25ef28fca367a6feca8ce555d4825a08cf"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.14/tuna-3.2.14-darwin-x86_64.tar.gz"
      sha256 "d831611e8e59569e5c889de2ea0cb5bd6de86fc837eeae78cfa7de4b9b8c215f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.14/tuna-3.2.14-linux-arm64.tar.gz"
      sha256 "9878ba9105eb9d91f5d511889b9069277658d0bc4935cd6e75c3ccef3ee9588c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.14/tuna-3.2.14-linux-x86_64.tar.gz"
      sha256 "4f95a7487d7aa1f8fd23a56aaa28da0127e2f67796e54df5c88bb1963b7580e9"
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
