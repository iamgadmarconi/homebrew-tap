class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.5/tuna-3.3.5-darwin-arm64.tar.gz"
      sha256 "3197d206e81afbb9f74c132c54866502bc949d4620d07d22d35ff0baedc2aeff"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.5/tuna-3.3.5-darwin-x86_64.tar.gz"
      sha256 "b4a96084eff34333db8b7edc167b7180ec187811716ce24801de3207ac977d86"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.5/tuna-3.3.5-linux-arm64.tar.gz"
      sha256 "0b826f046a9e21c0f4364ced0e9952fb3af15e5f8d712a31a67111caa81e315c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.5/tuna-3.3.5-linux-x86_64.tar.gz"
      sha256 "7c5a0cf75f71a9fe9f8d292eaa6bc3c915dfd68474c7b94485e3c50b98d835a0"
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
