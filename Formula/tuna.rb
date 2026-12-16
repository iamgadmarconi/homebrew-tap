class Tuna < Formula
  desc "Multi-agent coding harness for the terminal"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"
  version "3.0.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.4/tuna-3.0.4-darwin-arm64.tar.gz"
      sha256 "71517c1dc8a43a60a1f1b7c92624e4063ccb3e3642f3a231ad9182dc3634401c"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.4/tuna-3.0.4-darwin-x86_64.tar.gz"
      sha256 "f7782b9438415756cbfbe2662e7125e129db19bf2e2eb033385c905b7219eb7e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.4/tuna-3.0.4-linux-arm64.tar.gz"
      sha256 "1c351974a4855bb25045f22a5028f916183f2d06a4e8a75a9ba8146273f19201"
    end
    on_intel do
      url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/tuna-v3.0.4/tuna-3.0.4-linux-x86_64.tar.gz"
      sha256 "f4a800be94f33f8f4ae71c2b4fdbc74ff39dcd9acf55092d911dea6356449334"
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
