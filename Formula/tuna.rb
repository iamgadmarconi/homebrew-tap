class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.13"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.13/tuna-3.2.13-darwin-arm64.tar.gz"
      sha256 "3d73cff09c453b498b486ddf0315482b95b6180f788f71ca4bd09fed9cf1f30e"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.13/tuna-3.2.13-darwin-x86_64.tar.gz"
      sha256 "6242ea6664ead61de80a19f455dbd3267320c64c171b4588e6f18f34ba807943"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.13/tuna-3.2.13-linux-arm64.tar.gz"
      sha256 "e6765cf00eabffd187e195c163520eb67172658b962eb7159275fccd2601b999"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.13/tuna-3.2.13-linux-x86_64.tar.gz"
      sha256 "dd4737dd93cb55417810674b33fa02b8c35cae9097f5967e2d97efbbe606f2c6"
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
