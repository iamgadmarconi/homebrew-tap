class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.2/tuna-3.3.2-darwin-arm64.tar.gz"
      sha256 "8e7b31451b998b33722c8444c0bf28bf55558ad4a3b41fc97a141ce129055385"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.2/tuna-3.3.2-darwin-x86_64.tar.gz"
      sha256 "a5791a2824866af450c4f4a4b33c07eb95a57bbac91bb18767751b48b86a8fb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.2/tuna-3.3.2-linux-arm64.tar.gz"
      sha256 "7d79963a97942712c8a364c6a6e06cb71b24cd5b8a37dc67ba1aed2b4b018b3d"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.3.2/tuna-3.3.2-linux-x86_64.tar.gz"
      sha256 "54c35f27f066e7f418352030c453b608e145da5513e13386a7a417913901285f"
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
