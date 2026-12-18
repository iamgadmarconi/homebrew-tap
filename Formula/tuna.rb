class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.5/tuna-3.2.5-darwin-arm64.tar.gz"
      sha256 "ef6b9976e6f97f73fac3178166adf999b59fa24f814b02aeb1f4668f892069ff"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.5/tuna-3.2.5-darwin-x86_64.tar.gz"
      sha256 "39860fd5f273305287cca2bce43fd1444d04d684d3802c6f6280604e95914702"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.5/tuna-3.2.5-linux-arm64.tar.gz"
      sha256 "b248edf9c149f4096f60c11d090fb7115c70b4d2be415d72ffb031c72a741b79"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.5/tuna-3.2.5-linux-x86_64.tar.gz"
      sha256 "cf50656ac71a0d1b0c2981a0f4956773048ace44235794a075275ee841612ff7"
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
