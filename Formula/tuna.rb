class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "1.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.0/tuna-1.2.0-darwin-arm64.tar.gz"
      sha256 "4490bb47a2ab7f676c80f3f8bd83c155ddbc82620c9f327189868782c98139d4"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.0/tuna-1.2.0-darwin-x86_64.tar.gz"
      sha256 "702afb72cfe34ef0b601b7e75336a9be94d75fc83149400b1e7bd7debdeaaf64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.0/tuna-1.2.0-linux-arm64.tar.gz"
      sha256 "9b2cda1d52e7782adb2ef243c76d56a786bd939f317ffaf507b6b7fec83eeeba"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v1.2.0/tuna-1.2.0-linux-x86_64.tar.gz"
      sha256 "372bf20640446c7545738118b3be380847d48a9e3593e53276666d365c680750"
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
