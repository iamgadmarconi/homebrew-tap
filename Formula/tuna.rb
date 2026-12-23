class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.16"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.16/tuna-3.2.16-darwin-arm64.tar.gz"
      sha256 "3800f4ac7b61fda820fb6c673f1acabda59e559ecbc818ae4f5c3bb522f179ce"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.16/tuna-3.2.16-darwin-x86_64.tar.gz"
      sha256 "8efab28d50ec64172dd8c559adaffd1afbd8b50fa640f5de40f88f687211397d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.16/tuna-3.2.16-linux-arm64.tar.gz"
      sha256 "55a490ea45d4cceacadd1580ddbaf4cceea2c9ce26d94f47838040adffde1772"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.16/tuna-3.2.16-linux-x86_64.tar.gz"
      sha256 "1c34fb9cce5f2fe3da94cc737a090fdc93e1cb7ed2aa527d36d05e49efee4250"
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
