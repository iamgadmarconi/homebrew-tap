class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "2.1.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.1/tuna-2.1.1-darwin-arm64.tar.gz"
      sha256 "7e28dbe8a1cee953a99435ca145eae15264bd046accdfcd38215d946e08589b1"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.1/tuna-2.1.1-darwin-x86_64.tar.gz"
      sha256 "811914bc7da79091ff6b12e492376674ee3c046cb99058cae78a1141f90db897"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.1/tuna-2.1.1-linux-arm64.tar.gz"
      sha256 "8d4ec33d2bb8a08cfeb388279344be107fc73efcdf0a6676d0bd85e3b322d49a"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v2.1.1/tuna-2.1.1-linux-x86_64.tar.gz"
      sha256 "b93f4b43503919ba917550bd420823fda1b5ac9aca37829141180778d452a82b"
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
