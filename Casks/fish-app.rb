cask "fish-app" do
  version "2.3.1"
  sha256 "2baf5ceb7ddf68bd95bdb31e765d0178b1c5426269f7508d8a4dae5c3cdf5715"

  url "https://github.com/iamgadmarconi/homebrew-tap/releases/download/fish-v#{version}/Fish-#{version}.dmg"
  name "Fish"
  desc "Native macOS client for tuna coding agents"
  homepage "https://github.com/iamgadmarconi/homebrew-tap"

  auto_updates true
  depends_on macos: ">= :tahoe"
  app "Fish.app"

  uninstall quit: "dev.ego.fish"
  # Shared ~/.tuna state is deliberately preserved, including on zap.
end
