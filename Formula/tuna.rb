class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.6/tuna-3.2.6-darwin-arm64.tar.gz"
      sha256 "fab8e735f2e755b9e5b256d12d2408d6ec8884267b235e429259796a59e3ec67"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.6/tuna-3.2.6-darwin-x86_64.tar.gz"
      sha256 "ee1a6d9aedf25dcb0c51224e380362385f922678c34169eff5d0563ba941849e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.6/tuna-3.2.6-linux-arm64.tar.gz"
      sha256 "52c8ce0f425e9c54c85be3a705af60c78c77f3468c710337075db233ebde7fc6"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.6/tuna-3.2.6-linux-x86_64.tar.gz"
      sha256 "c0490f7ca6c7775a48ac95261966d96726293b2cf9777800d5e10bf89dab06b2"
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
