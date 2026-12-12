cask "fish-app" do
  version "2.0.1"
  sha256 "fb8df466f04fd731528dbacd1599065b9289cf582ae298ca29e8e0a9099d7e15"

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
