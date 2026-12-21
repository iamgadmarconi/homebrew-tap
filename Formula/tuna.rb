class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.2.12"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.12/tuna-3.2.12-darwin-arm64.tar.gz"
      sha256 "c6ab12f6d382e4eda7f2f92842803488a687b0e394a82731ec96367179cc739c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.12/tuna-3.2.12-darwin-x86_64.tar.gz"
      sha256 "88526dbc3ce44a29e7b42ca165691e95010ca520c677bc63d3c08a2312a6aa62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.12/tuna-3.2.12-linux-arm64.tar.gz"
      sha256 "c97f01dc9f005e78e195c7749b82a1edca978efa1a63205dd508c80ea599ae64"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.2.12/tuna-3.2.12-linux-x86_64.tar.gz"
      sha256 "cda44fbf9bb29a54315d3f6f81940febaa03fc091059508b71cc9405874336bf"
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
